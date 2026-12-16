# Ética comprobable · Síntesis

**v0.63** · [English](SYNTHESIS.md) · **Español** · [Català](SYNTHESIS.ca.md) · [中文](SYNTHESIS.zh.md) · [Français](SYNTHESIS.fr.md) · [Deutsch](SYNTHESIS.de.md) · [日本語](SYNTHESIS.ja.md)

**Dónde acaba la lógica y empieza la elección. Estado tras la v0.63, 16 de diciembre de 2026.**

Miquel Rodríguez Gámez · [Créditos](README.es.md#créditos)

Este documento resume, en lenguaje claro, qué ha comprobado esta investigación, con qué premisas vale cada resultado y qué preguntas siguen abiertas. Su objetivo es mostrar **qué principios se contradicen solos**, **qué actuaciones se sostienen una vez elegidas unas premisas explícitas** y **dónde cae la frontera —y dónde se solapan— lo objetivo y lo subjetivo en la moral**. Cada apartado enlaza con las versiones que guardan las demostraciones, las auditorías y las fuentes. Los resultados principales se comprueban juntos en [`lean/Estudio.lean`](lean/Estudio.lean).

**Marco mínimo de reglas para una sociedad abierta.** Bajo las premisas del estudio, una sociedad libre sostiene cada pilar con el medio más ligero que funcione: deja precios, acuerdos, ideas debatibles y convivencia cotidiana a la iniciativa, los acuerdos voluntarios y la moral compartida, y reserva la ley sólo a donde eso no basta. Ese suelo mínimo asegura reparación ante fuerza, robo y engaño, tratos claros entre desconocidos, juicios con pruebas que separen culpa y azar, un operador identificable con respaldo detrás de todo sistema autónomo de IA, y límites frente a daños a terceros, violencia y agotamiento de bienes comunes. A la vez, mantiene abierta la entrada frente a privilegios, cárteles y monopolios (con redes abiertas y cambio fácil de proveedor), deja fuera del mercado cargos públicos, justicia, vidas humanas y seres sin contrato, somete a los árbitros a control recíproco, cuentas claras, revocación y pocas leyes con caducidad, y mejora en el tiempo con pilotos reversibles y segunda oportunidad respetando lo vital. Sobre ese suelo caben múltiples sociedades libres ([v0.37](versiones/estudio_v37.md)–[v0.60](versiones/study_v60.md)), siempre dentro de la franja sana en que las garantías mínimas no rebasen la capacidad ciudadana de auditarlas y con frenos equilibrados frente al crecimiento inercial del poder ([v0.53](versiones/estudio_v53.md), [v0.54](versiones/estudio_v54.md)).

## 1. La teoría

**Ideas de partida.**
- La conciencia es la capacidad de sentir y vivir experiencias. Mirarse a uno mismo es su parte reflexiva.
- No todo ser que siente puede responder de sus actos como agente moral.
- Tener voluntad propia exige poder elegir el propio rumbo, no tenerlo todo bajo control.
- Poder hacer algo no da derecho a hacerlo.
- Imaginar algo no es desearlo, aprobarlo ni hacerlo. Comprender el mal no exige vivirlo ni cometerlo.

**El bien.** Incluye seguir existiendo como ser consciente, estar bien, decidir el propio rumbo y conservar la integridad. El estudio no reduce todo a una sola cifra ni suma el bien de unas personas para compensar el mal hecho a otras.

**La justicia.** Una sociedad es justa cuando cumple cuatro puntos: nadie, tampoco quien manda, impone a otro una carga sin una razón válida, la misma para cualquiera en su lugar; el daño causado se repara; todos sus miembros tienen al menos un mínimo aceptable de oportunidades, sea cual sea su origen; y respeta a las sociedades distintas de la propia, sin imponerles su forma de vivir. A partir de ahí, cada sociedad decide cuántas oportunidades ofrece y qué hace obligatorio ([v0.62](versiones/study_v62.md)). Que algo beneficie a la mayoría, que alguien lo necesite o que sepa más no le da por sí solo autoridad sobre otro. Aquí se distinguen cosas que suelen mezclarse:
- defenderse y someter a otro;
- aceptar un acuerdo de verdad y ceder sin alternativa;
- no dañar y estar obligado a ayudar;
- tener un deber y que otro pueda exigírtelo por la fuerza.

Elegir un mal menor no da derecho a imponérselo a nadie.

**Las cinco normas propuestas.** La [v0.4](versiones/estudio_v04.md#22-núcleo-normativo-mínimo-propuesto) planteó cinco reglas revisables:

- **N1. Importa quien siente.** El sufrimiento cuenta como razón para reducirlo, salvo razones de peso en contra. El bienestar y seguir viviendo cuando se desea cuentan a favor.
- **N2. Sin privilegios por nombre.** Sufrimientos iguales reciben igual consideración: nadie vale más sólo por ser quien es.
- **N3. No someter a otro.** Nadie puede usar la vida de otro para sus propios fines sin una justificación independiente. Que sume más para el grupo no basta.
- **N4. Acuerdos válidos.** Un acuerdo sólo vale si quien acepta entiende, decide libremente, puede decir que no y no perjudica derechos de terceros.
- **N5. Defensa limitada.** Cabe defenderse o defender a otro dentro de límites claros.

Son propuestas explícitas, no verdades demostradas. Las personas reales saben poco y pueden poco; estas normas orientan, pero no garantizan que todos coincidan.

**Qué no puede negarse (el núcleo) y qué sigue siendo propuesta.** La [v0.33](versiones/estudio_v33.md) separó lo que una moral coherente no puede negar sin mandar a alguien hacer algo y lo contrario a la vez:
- poder hacer algo, necesitarlo, saber más, quererlo o verlo como mal menor no dan autoridad por sí solos cuando chocan dos personas;
- un fin bueno no justifica cualquier medio;
- nadie tiene deber de obedecer títulos enfrentados (primera mitad de N3);
- un acuerdo impuesto o que pisa derechos de terceros no vale (N4);
- imaginar no es aprobar.

La [v0.34](versiones/estudio_v34.md) midió el alcance real de ese núcleo en cuatro pasos:
- **No obedecer no basta para prohibir forzar:** pasar de «no debes obedecer» a «nadie puede obligarte» exige añadir la regla puente «no forzar a quien no debe». La lógica sola siempre deja caber una moral sin ningún deber.
- **Sin privilegios por nombre:** cruzar coherencia con que los nombres no importen ([v0.7](versiones/estudio_v07.md)) elimina al tirano único y deja sin desempatar los choques totalmente simétricos, pero aún no obliga a la igualdad de fondo (N2 sigue aparte).
- **Sólo obliga lo que se puede cumplir:** si nadie tiene deberes imposibles, un ser incapaz de seguir normas no es agente moral. Para cerrar dilemas y promesas incompatibles hace falta exigir además que dos deberes puedan cumplirse juntos.
- **Choques entre personas distintas:** exigir que todos puedan cumplir sus deberes a la vez en el mismo mundo atrapa conflictos físicos —como cruzar a la vez un puente estrecho— que la v0.33 no veía.

Todo lo demás sigue como propuesta explícita (qué cuenta como bien, N1, N2, N5, la regla de no forzar y el amor práctico de la [v0.36](versiones/estudio_v36.md)): negarlo no produce contradicción lógica, y sin un juez común ninguna propuesta puede declararse «la mejor conocida» con su propia vara.

**Las tres zonas de la moral.** Comprobado como un único sistema en la [v0.42](versiones/estudio_v42.md), el mapa separa tres terrenos:
- **Zona objetiva (no depende del gusto de nadie):** la lógica, que exista alguna verdad ([v0.27](versiones/estudio_v27.md)), los límites que impiden mandatos contradictorios o imposibles ([v0.33](versiones/estudio_v33.md), [v0.34](versiones/estudio_v34.md)), y las consecuencias probadas sobre cooperación sin sumar personas, decisión local frente a centros adaptativos, reparto de riesgos, control del poder ante costes ciudadanos, precios con ruido y libre entrada, leyes sobrantes, defensa sin censura, razones públicas auditables, límites del código digital, techo ecológico con prioridad vital, reforma reversible con caducidad normativa, responsabilidad por sistemas autónomos de IA, tensiones entre protección y transparencia, frenos mínimos al crecimiento del poder con sus límites, precaución justa sin sesgo de sustrato ante mentes inciertas, límites a la apropiación privada originaria sobre recursos naturales, lo que un dato puede y no puede zanjar sobre una premisa, cuándo hace falta un poder obligatorio, a qué Estado lleva cada orden de prioridades y qué tamaños de Estado se pueden descartar ([v0.35](versiones/estudio_v35.md)–[v0.60](versiones/study_v60.md)).
- **Zona de solapamiento (nace en sujetos, pero fija hechos o ataduras reales):** el sufrimiento y el bienestar ([v0.4](versiones/estudio_v04.md), [v0.7](versiones/estudio_v07.md)), que sólo existen vividos por alguien pero son reales te gusten o no; los acuerdos, la confianza y los vínculos nacidos de aceptación o dependencia creada ([v0.24](versiones/estudio_v24.md), [v0.25](versiones/estudio_v25.md), [v0.41](versiones/estudio_v41.md)); la prudencia con lo que cada uno sabe ([v0.22](versiones/estudio_v22.md), [v0.32](versiones/estudio_v32.md)); y la responsabilidad por daño, los fondos compartidos y la vigilancia ejercida por los afectados ([v0.38](versiones/estudio_v38.md)–[v0.40](versiones/estudio_v40.md)).
- **Zona subjetiva (donde la lógica no decide ni debe entrar):** los proyectos de vida propios, a quién elegir querer y cuidar con los propios medios sin dañar a nadie ([v0.36](versiones/estudio_v36.md), [v0.41](versiones/estudio_v41.md)), dar más de lo debido, elegir entre bienes justos incompatibles ([v0.22](versiones/estudio_v22.md)) y comprometerse con las normas con contenido.

## 2. El método

No se busca dar la razón al estudio a cualquier precio, sino averiguar en qué condiciones funciona y dónde falla.

- **Clasificar cada paso.** Se distingue qué es definición, qué es premisa elegida, qué es teorema, qué es contraejemplo y qué sigue abierto.
- **Buscar contraejemplos.** Un contraejemplo cumple casi todas las premisas y aun así rompe la conclusión; así se ve qué premisa era indispensable.
- **Comprobar con ordenador.** Lean 4 verifica cada demostración y Python repasa los modelos finitos caso por caso. Cada entrega guarda su auditoría y el registro de lo ejecutado.
- **Llevar la cuenta de las premisas.** La [v0.9](versiones/estudio_v09.md#7-registro-de-supuestos) reunió todos los supuestos en una tabla, que cada entrega posterior amplía. La [v0.57](versiones/study_v57.md) contrasta 30 premisas de hecho con datos publicados. La [v0.58](versiones/study_v58.md) hace lo mismo con 15 preguntas de hecho sobre cuándo hace falta un Estado; la [v0.59](versiones/study_v59.md), con 17 sobre qué Estado; y la [v0.60](versiones/study_v60.md), con 20 sobre su tamaño.
- **Separar teoremas generales de modelos esquemáticos.** Desde la auditoría interna de la [v0.53](versiones/estudio_v53.md) se distinguen explícitamente los resultados estructurales generales (sin números fijos: lógica, vigilancia en ciclo, colapso por acumulación, separación culpa/reparación y condiciones paramétricas de control, precios y subsidiariedad) de los modelos esquemáticos y listas de criterios con valores ilustrativos (`v0.37`–`v0.52`), que muestran coherencia o contraejemplos concretos pero no demuestran por sí solos qué valores rigen en el mundo real.

## 3. De mis razones a las tuyas

Darse cuenta de que otro sufre no obliga por sí solo a evitarlo: alguien puede saberlo y aun así elegir dañarlo. Y que una opción convenga al conjunto no dice quién tiene derecho a decidir por quién ([v0.6](versiones/estudio_v06.md)).

Si alguien sólo parte de cuidar su propio sufrimiento, ni la lógica, ni buscar sus propios fines, ni cambiar los nombres le crean razones hacia otro ser. Pasar a preocuparse por los demás exige añadir una premisa más ([v0.7](versiones/estudio_v07.md)). La [v0.9](versiones/estudio_v09.md) analiza cuatro intentos clásicos de dar ese salto y fija exactamente qué premisa necesita cada uno.

La [v0.8](versiones/estudio_v08.md) mostró además que cuidar de tu yo futuro y cuidar de otro exigen el mismo tipo de paso lógico, y precisó cuatro casos prácticos:
- cuándo importa rescatar a más personas;
- cuándo puede suponerse el permiso para ayudar a alguien inconsciente;
- cuándo el silencio vale como aceptación;
- cuándo prever un problema obliga a actuar antes.

## 4. Daños de distinta gravedad

¿Cómo comparar daños muy distintos sin sumar personas como si fueran números? Sin reglas extra, sólo está claro qué opción es peor cuando empeora algo sin mejorar nada. Si además se quiere impedir que bastantes molestias leves pesen más que una muerte, hay que pagar uno de tres precios ([v0.10](versiones/estudio_v10.md)):
- aceptar que suficientes molestias leves acaban superando a un daño grave;
- marcar un salto brusco entre daños de distinto tipo;
- o aceptar que el orden de preferencias no siempre se encadena en línea recta.

Ese salto entre tipos de daño funciona si se apoya en si el daño puede compensarse de verdad ([v0.11](versiones/estudio_v11.md), [v0.12](versiones/estudio_v12.md)), siempre que pague quien consiente ([v0.13](versiones/estudio_v13.md)). Pero tiene un límite: si una muerte se mide por los años de futuro que quita, las muertes van cambiando poco a poco y la frontera se deshace; sólo resiste si se mide por la voluntad de seguir viviendo ([v0.14](versiones/estudio_v14.md)).

Por otro lado, que haya conciencia en el universo sólo vale a través de quienes la viven; darle un valor infinito aparte hace que lo que debes a alguien dependa de seres a los que tu acto ni toca ([v0.15](versiones/estudio_v15.md)). Y si sólo cuentan los daños cercanos en gravedad, siempre aparece algún menú donde tu elección cambia según qué otras opciones estén presentes ([v0.16](versiones/estudio_v16.md)).

## 5. Pactos y terceros

Si bastara con el acuerdo libre entre participantes, un cártel sin fuerza ni engaño sería válido. Para considerarlo injusto hace falta admitir que un pacto puede ser injusto aunque cada acto suelto sea libre. Las cuatro reglas clásicas que intentan frenarlo tienen todas un precio ([v0.17](versiones/estudio_v17.md)):
- **No perjudicar a terceros** también prohibiría la competencia normal.
- **Exigir el precio de la competencia** desincentiva inventar cosas caras de crear.
- **El juego limpio** depende de qué reglas des por buenas de entrada.
- **Prohibir pactos de precio** condena por igual a un cártel y a un sindicato.

## 6. Saber, decir y cambiar de opinión

**Qué puede saberse** ([v0.18](versiones/estudio_v18.md)):
- Dar por cierto todo lo que nadie ha refutado lleva a aceptar a la vez una afirmación y su contraria cuando la experiencia no decide.
- Una señal sólo sirve de pista si aparece más a menudo cuando algo es verdad que cuando es falso.
- Cada uno sabe por experiencia que siente, pero ningún experimento demuestra con certeza si otro ser siente; tratar con precaución a quien la experiencia no descarta es la regla segura más prudente.

**Contar lo que se sabe** ([v0.20](versiones/estudio_v20.md), [v0.29](versiones/estudio_v29.md)):
- El conocimiento sirve al objetivo de quien lo recibe: ayuda a hacer el bien o a hacer daño.
- Para quien decide, conocer toda la verdad nunca es peor que ser engañado (mentir es decidir en su lugar), pero una verdad suelta entre creencias falsas puede hacerle elegir peor, y decírsela a un agresor puede dañar a su víctima.
- Para quien decide bien, recibir información gratis nunca empeora el resultado esperado, aunque pueda salir mal en un caso concreto.

**Cambiar de opinión** ([v0.21](versiones/estudio_v21.md)): mantener una preferencia sólo va contra la razón cuando conoces toda la verdad, la otra opción sirve mejor a tu propio fin y ningún compromiso previo te ata.

## 7. Más vidas

Que existan más conciencias no hace mejor el mundo automáticamente. Que nazcan nuevas vidas mejora el mundo —sin sumar el bienestar de unas personas con el de otras— cuando la cooperación libre mejora a quienes ya viven, no empeora a nadie y las nuevas vidas merecen ser vividas.

Ese camino se detiene cuando más gente deja menos para cada uno. A partir de ahí, sólo sumar el bienestar de todos pide seguir añadiendo vidas incluso empobreciendo a cada persona. Y añadir a alguien que no cambia la vida de nadie no es mejor ni peor, pero esa neutralidad no puede tratarse como simple igualdad sin contradecirse ([v0.19](versiones/estudio_v19.md)).

## 8. Deberes, cooperación, daño, poder y afectos

**Lo mejor y lo debido** ([v0.22](versiones/estudio_v22.md), [v0.23](versiones/estudio_v23.md)):
- Lo mejor en realidad puede no saberse: con diez mineros atrapados en uno de dos pozos sin saber cuál, lo debido es una acción segura que sabes que no es la mejor posible.
- Tres reglas para ayudar dan resultados muy distintos: **no desperdiciar** sólo obliga si no te cuesta nada (no obliga a sacar a un niño de un estanque si te mojas); **hacer lo que más suma** obliga incluso a lanzarse sobre una granada y no deja espacio a la generosidad libre; **poner un umbral** obliga en el estanque y no en la granada, pero requiere elegir dónde cae el corte.
- Si lo debido es coherente al añadir y quitar opciones, define un «mejor» único y ese «mejor» devuelve el mismo deber: la lógica sola no decide cuál va primero.

**Confianza y deberes aceptados** ([v0.24](versiones/estudio_v24.md), [v0.25](versiones/estudio_v25.md)):
- Confiar en alguien no basta para exigirle algo por la fuerza si no se ve lo que recibe, pero crea un deber callado de cuidado que se vuelve exigible al aceptar; y quien hace que otro dependa de él debe cumplir o avisar a tiempo.
- Aceptar que «existen deberes» sólo descarta que todo dé igual, pero no decide ningún caso. Lo que uno sólo se promete a sí mismo puede soltarlo; atan los compromisos aceptados ante otro.

**Libertad personal frente a evitar desperdicios** ([v0.35](versiones/estudio_v35.md)):
- Si dos personas se entrometen en lo que hace la otra, proteger su esfera privada (N3) choca con evitar resultados peores para ambos. Basta que una sea tolerante para que no haya bucle.
- Un acuerdo voluntario (N4) permite cooperar sin imposiciones, pero se rompe si no hay compromiso real. Y si lo que cada uno quiere cambia al revés según lo que haga el otro, las propias esferas privadas chocan entre sí sin solución estable.

**El amor práctico como propuesta** ([v0.36](versiones/estudio_v36.md)):
- El estudio adopta el cuidado voluntario hacia toda conciencia como propuesta explícita, subordinada a la justicia (N3–N4) y no deducible por lógica.
- El cuidado mutuo estabiliza la cooperación sin usar fuerza y mueve a ayudar más allá de lo obligatorio, pero cuidar en solitario ante un egoísta expone al abuso.
- Ningún amor da derecho a imponer a alguien «su bien» por la fuerza, y nadie puede estar obligado a sentir un cariño involuntario, sólo a actuar con cuidado.

**Decisiones en grupo y descentralización** ([v0.37](versiones/estudio_v37.md)):
- Sin acuerdo de todos, dar veto a cualquiera privilegia no cambiar nada, mientras que votar por mayoría puede entrar en bucles donde decide quien fija el orden de votación y puede perjudicar a minorías. Esos bucles son posibles pero muy raros: un caso en 253 elecciones reales ([v0.57](versiones/study_v57.md)).
- En el modelo, decidir en local funciona mejor en asuntos propios cuando los de cerca saben más, y permite marcharse si algo va mal (N4). Los programas reales de descentralización dan resultados mixtos ([v0.57](versiones/study_v57.md)).
- Aun así, lo local falla solo ante tres casos: daños a vecinos sin voto (como contaminar un río), bienes compartidos y minorías atrapadas sin salida. Combinar autonomía local con un suelo común mínimo supera a ambos extremos, mientras ese suelo común no se corrompa.

**Daño, reparación, previsibilidad y responsabilidad** ([v0.38](versiones/estudio_v38.md)):
- Medir el daño por su coste de reparación a precio de mercado aporta objetividad en bienes sustituibles, pero falla si olvida el **daño moral** (que exige reconocimiento sincero, no sólo dinero), si tasa lesiones según el sueldo de la víctima (contra N2) o si pone un precio finito a la muerte.
- Como una muerte no puede deshacerse, el deber no es lo imposible, sino mitigar y reconocer la falta.
- Ninguna vara única puede medir a la vez lo que uno controlaba y el daño ocurrido por azar: separar **culpa** (agravada por la previsibilidad) y **deber de reparar** (atado al daño real) resuelve la paradoja.
- Usar el daño como medio queda vetado (N3); un daño colateral previsto sólo cabe si no hay alternativa limpia y es proporcionado, y aun así deja un daño real que reparar. Si alguien entrega un medio a un tercero libre y el abuso era previsible, ambos responden sin eximir nunca al tercero.

**Reparación social, accidentes sin culpa y riesgo compartido** ([v0.39](versiones/estudio_v39.md)):
- En un accidente imprevisible grande hay dos inocentes (víctima y causante sin culpa): repartir el golpe sólo entre ellos arruina al menos a uno, mientras que un fondo común entre quienes participan en esa actividad repara el daño sin arruinar a nadie.
- Esa contribución se legitima por compartir la actividad o un acuerdo previo (N4), sin cobrar a terceros ajenos (N3) ni culpar al grupo; ante infortunios sin ningún vínculo compartido, ayudar depende de las propuestas (N1 o v0.36).
- El fondo debe cubrir sólo lo imprevisible: si paga igual las imprudencias evitables, premia el descuido y empeora a todos. Y cuando un culpable no puede pagar hoy, un fondo de respaldo que adelanta el pago a la víctima manteniendo la deuda del culpable protege a la víctima sin perdonar la falta ni sustituir el reconocimiento moral.

**Control del árbitro y reciprocidad de la responsabilidad** ([v0.40](versiones/estudio_v40.md)):
- En cualquier grupo finito, vigilar sólo de arriba abajo deja siempre una cima sin vigilancia; para que nadie se juzgue a sí mismo hace falta un ciclo de control recíproco (al menos dos instancias).
- Si quien arbitra juzga sus propios abusos o queda fuera de la norma que exige a los ciudadanos, abusar le conviene siempre; la responsabilidad debe ser recíproca.
- Los contrapesos mutuos frenan el abuso en solitario, pero permiten que los vigilantes pacten en secreto si hay opacidad o si los afectados no pueden revocarlos. Sólo cerrar el circuito con transparencia y revocación ciudadana deja la honestidad como única salida estable y devuelve su ventaja a la subsidiariedad —con el límite práctico de que apilar demasiada burocracia cuesta más que la corrupción evitada.

**Vínculos cercanos frente a imparcialidad** ([v0.41](versiones/estudio_v41.md)):
- Cuidar primero de los tuyos encaja con reglas iguales para todos: la regla «cada cual cuida especialmente de los suyos» no da privilegios por nombre propio.
- La línea práctica separa la **esfera privada** (usar tu tiempo y recursos para los tuyos sin dañar a nadie es legítimo) del **cargo común** (favorecer a un allegado con menos mérito desde un puesto o fondo común es favoritismo injusto y obliga a apartarse del caso).
- Ningún vínculo autoriza a dañar a un tercero inocente (N3). Al repartir ayuda ante urgencias extremas ajenas, conciliar cariño y urgencia exige elegir un umbral explícito. Y los deberes especiales legítimos nacen de la aceptación libre o de haber creado la dependencia, nunca de etiquetas grupales impuestas ni de complicidades dañinas.

**Prueba conjunta unificada y mapa de las tres zonas** ([v0.42](versiones/estudio_v42.md)):
- Los siete pilares de la v0.33 a la v0.41 se han comprobado juntos en un único modelo no vacío y sin sacrificar a nadie por la suma del grupo.
- Ningún pilar sobra: en una prueba de estrés de `128` combinaciones, quitar cualquiera de los siete rompe un resultado concreto y sólo la combinación completa pasa todas las pruebas.
- A la vez, existen múltiples sociedades igual de válidas que discrepan legítimamente en umbrales o acuerdos, dejando probada la separación entre zona objetiva, zona de solapamiento y zona subjetiva.

**Dependencia inicial, interdependencia y tradiciones no occidentales** ([v0.43](versiones/estudio_v43.md)):
- Nadie empieza la vida firmando contratos: exigir devolución inmediata abandona a niños pequeños y mayores vulnerables, mientras la obediencia jerárquica ciega avala órdenes dañinas contra terceros. La reciprocidad diferida acotada por justicia (en diálogo con la tradición confuciana y la ética comunitaria africana) sostiene a todas las generaciones sin exigir sometimiento ciego.
- Restringir la protección a contratantes o cooperadores deja fuera a seres que sienten pero no pueden pactar ni cooperar (cerrando el hueco de la v0.19). Proteger por sintiencia (N1 y no dañar budista) cubre a todos los que sienten con protección pasiva sin imponer deberes imposibles a quien no puede seguir normas.
- En bienes compartidos interdependientes, una regla bilateral aislada no ve el colapso por acumulación: un acto pequeño no rompe nada solo, pero bastantes actos idénticos derrumban el sistema, exigiendo cuotas sostenibles conjuntas. Si el daño crece desde el primer acto, cada uno ya daña un poco, y el límite compartido sigue haciendo falta ([v0.57](versiones/study_v57.md)).
- El debate clásico chino entre Mozi (cuidado inclusivo) y Mencio (raíz familiar) converge con la v0.41: el cuidado gradual acotado por justicia evita a la vez la agresión tribal, el borrado de la familia y el nepotismo en cargos comunes.

**Cálculo económico, dinero y sus límites** ([v0.44](versiones/estudio_v44.md)):
- **Con reglas justas y en bienes materiales, perder capacidad de cálculo económico aumenta la incertidumbre y el desperdicio, y hace peor el mundo para quienes quieren evitar escasez y sufrimiento innecesarios.**
- En bienes sustituibles con escasez cambiante, guiarse por señales de precio desperdicia estrictamente menos que cualquier plan fijo sin precios; cuando la escasez no cambia, esa ventaja desaparece.
- Que haya menos desperdicio es un hecho descriptivo: para declarar peor o indeseable un mundo sin cálculo económico hace falta añadir explícitamente una premisa de valor (N1, «menos desperdicio de recursos útiles es mejor»); una vez añadida, la conclusión es objetiva para quienes la comparten.
- El precio sin límites morales tiene tres cegueras: aprueba extracciones privadas que colapsan bienes comunes (v0.43), amplifica tanto el abuso como el bienestar según el fin de quien calcula (v0.20), y deja invisibles a seres sintientes sin dinero.
- Poner precio de mercado a cargos públicos, impunidad legal, reconocimiento moral o vidas humanas rompe la imparcialidad (v0.41), la reciprocidad ante la ley (v0.40) y la dignidad (v0.38): el dinero funciona bien como herramienta acotada dentro de un suelo común justo, no como medida universal de todo valor.

**Competencia libre, margen cero, monopolios y captura del árbitro** ([v0.45](versiones/estudio_v45.md)):
- En bienes replicables sin barreras legales, la competencia en precios empuja el margen extraordinario hacia cero y amplía el acceso frente al monopolio; pero mirar sólo la media del margen engaña, porque un monopolio (`+m`) compensado por una ruina (`-m`) también da media cero.
- Retirar al Estado elimina privilegios legales, pero no impide todos los monopolios: costes fijos altos crean monopolio natural, el efecto de red concentra elecciones libres y los cárteles voluntarios replican al monopolista ([v0.17](versiones/estudio_v17.md)).
- Forzar margen cero desde el primer día impide amortizar inventos costosos (`acceso = 0`); la competencia dinámica —margen temporal para inventar seguido de rápida erosión al coste— supera en acceso tanto al margen cero forzado como al monopolio permanente con una media baja pero positiva (operar a coste desde el día uno exige financiación previa aparte).
- Un árbitro impune convierte las barreras monopolísticas en ganancia mutua (captura regulatoria), mientras un mercado sin suelo común colapsa bienes compartidos: hace falta unir libre entrada con un suelo común mínimo bajo control recíproco, transparencia y revocación ciudadana ([v0.40](versiones/estudio_v40.md)).

**Moral compartida, presión social y criterio de ley sobrante** ([v0.46](versiones/estudio_v46.md)):
- En comunidades visibles donde el freno moral y la reputación superan la tentación (`tent < m + rep`), las normas compartidas sostienen la convivencia sin ley coercitiva ni coste de vigilancia; pero la presión social sola falla ante el anonimato, el coste personal de boicotear o sancionar, los rumores sin pruebas sobre inocentes, las minorías atrapadas ([v0.37](versiones/estudio_v37.md)) y el colapso de bienes compartidos ([v0.43](versiones/estudio_v43.md)). Lo que cuenta es que la noticia viaje, no que la comunidad sea pequeña ([v0.58](versiones/study_v58.md)).
- Donde la moral compartida ya basta (`e < m`), poner una multa débil (`f ≤ e`) puede desplazar el deber moral hacia un precio permitido, reducir el cumplimiento y agravar el coste social, y una multa fuerte redundante desperdicia gestión; sólo cuando falta base moral (`m ≤ e`) una regla calibrada mejora el balance.
- Cuando la complejidad legal supera la capacidad ciudadana de auditoría (`K < L`), los ciudadanos solos ya no pueden vigilar y la colusión de los árbitros vuelve a ser posible aunque exista revocación ([v0.40](versiones/estudio_v40.md)), salvo que vigilantes fiables revisen lo que el ciudadano no puede ([v0.57](versiones/study_v57.md)), mientras el papeleo fijo complejo expulsa a pequeños competidores y protege a los grandes sin nombrar monopolios ([v0.45](versiones/estudio_v45.md)).
- Un criterio de cuatro filtros independientes —proteger a terceros o bienes comunes, insuficiencia de la moral voluntaria, balance positivo de coste y claridad con acceso igualitario— separa objetivamente las leyes sobrantes de un suelo legal mínimo necesario, dejando los riesgos preventivos intermedios en la zona plural de cada sociedad ([v0.42](versiones/estudio_v42.md)).

**Paradoja de la tolerancia, corte de conducta y captura del censor** ([v0.47](versiones/estudio_v47.md)):
- No existe paradoja lógica cuando la tolerancia se formula como libertad igual y compatible para todos ([v0.34](versiones/estudio_v34.md)): vetar el sometimiento (N5) conserva la convivencia libre, mientras tolerar el sometimiento es incompatible con la libertad de la víctima y colapsa la sociedad abierta en tiempo finito ante cualquier coerción activa (`L ≤ t * c`), igual que recortar libertades pacíficas en nombre de la defensa (`L ≤ t * r`).
- Separar opiniones debatibles de fuerza o incitación inminente sin margen de debate domina a los dos extremos: mientras el contraargumento y la opinión pública contengan la idea (`dano < arg + rep`), debatir cuesta `0` frente a la censura (y prohibir opiniones debatibles resulta ley sobrante en la [v0.46](versiones/estudio_v46.md)); ante coacción o peligro inminente, la defensa legal acotada supera a confiar sólo en el debate.
- Dar poder de veto a un árbitro impune ([v0.40](versiones/estudio_v40.md)) o armado con etiquetas vagas que superan la capacidad ciudadana de verificación (`K < V`, [v0.46](versiones/estudio_v46.md)) apaga la transparencia, vuelve a hacer posible la colusión `(corrupto, corrupto)` e induce silencio sobre disidentes pacíficos.
- Cuatro requisitos independientes —conducta coactiva o inminente, prueba pública y criterio claro, control recíproco con revocación y proporcionalidad— separan la defensa legítima de la censura arbitraria; en la franja gris preventiva, el umbral según la solidez institucional queda en el pluralismo razonable ([v0.42](versiones/estudio_v42.md)) y la crítica o distancia social no coactiva en la libertad privada.

**Experiencias místicas, testigos contradictorios y legitimación de gobiernos** ([v0.48](versiones/estudio_v48.md)):
- Si una causa trascendente y un estado alterado de la conciencia producen la misma vivencia y el mismo relato ([v0.18](versiones/estudio_v18.md)), lo vivido no decide entre ambos, y multiplicar testigos con fisiología o cultura común sin ventaja individual conserva exactamente el empate ([v0.26](versiones/estudio_v26.md)).
- Ante testigos místicos contradictorios, al menos uno falla necesariamente, la intensidad subjetiva no desempata y la experiencia mística no puede conferir autoridad por sí sola en ninguna moral coherente ([v0.33](versiones/estudio_v33.md)) ni composible ([v0.34](versiones/estudio_v34.md)).
- Legitimar gobiernos en credenciales místicas privadas inauditables o en mandatos sagrados irrevocables convierte al gobernante en juez de su propia causa y deja la puerta abierta a la colusión `(corrupto, corrupto)` ([v0.40](versiones/estudio_v40.md)); sólo la razón pública verificable (`L ≤ K`, [v0.46](versiones/estudio_v46.md)) con revocación ciudadana cierra el control.
- La experiencia mística encaja plenamente en la vida privada (sentido personal o compasión, [v0.36](versiones/estudio_v36.md)) y en comunidades espirituales que cumplan cuatro condiciones independientes: adhesión voluntaria, salida libre, sin coacción sobre terceros y separación respecto al cargo público ([v0.37](versiones/estudio_v37.md), [v0.42](versiones/estudio_v42.md)).

**Registros abiertos sin árbitro único (blockchain y Bitcoin) y sus límites frente al mundo físico** ([v0.49](versiones/estudio_v49.md)):
- En reglas internas puramente digitales (evitar doble gasto y fijar un tope de emisión), Bitcoin y las cadenas públicas de bloques demuestran con hechos que la verificación mecánica abierta bloquea el abuso sin árbitro único impune ([v0.40](versiones/estudio_v40.md)) y ofrece una salida creíble frente a bloqueos o abusos monetarios ([v0.37](versiones/estudio_v37.md)).
- Desde dentro del registro digital, una entrega libre cumplida y un engaño o firma bajo amenaza presentan la misma firma válida ([v0.18](versiones/estudio_v18.md)): conectar el código al mundo físico reintroduce un oráculo humano vulnerable a abuso y colusión ([v0.40](versiones/estudio_v40.md)), mientras sin fraude el pago directo ahorra costes y con fraude la mediación o depósito en garantía (*escrow*) reduce el daño.
- La seguridad sin Estado exige mayoría honesta (`poderAtacante < poderHonesto`), puede erosionarse por costes fijos de validación o efecto de red ([v0.45](versiones/estudio_v45.md), [v0.46](versiones/estudio_v46.md)) y sigue ciega ante el colapso de bienes comunes físicos ([v0.43](versiones/estudio_v43.md), [v0.44](versiones/estudio_v44.md)).
- Cuatro condiciones independientes —hecho digital interno, validación dispersa, externos cubiertos y voluntariedad— acotan cuándo basta el registro sin árbitro; elegir entre pago irreversible y mediación ante riesgos intermedios pertenece al pluralismo y a la libertad privada ([v0.42](versiones/estudio_v42.md)).

**Huella vital, techo sostenible, necesidades desiguales y regeneración voluntaria** ([v0.50](versiones/estudio_v50.md)):
- Si vivir con bienestar básico exige una huella inevitable (`hVital > 0`), minimizar contaminación a cualquier precio sacrifica la vida incluso cuando el entorno absorbe esa huella sin colapsar; en un entorno ya limpio (`stock = 0`), dejar saldo negativo es imposible y no puede ser deber universal bajo «deber implica poder» ([v0.34](versiones/estudio_v34.md)), y exigirlo sin tope borra la línea entre obligación y generosidad ([v0.22](versiones/estudio_v22.md)).
- Cierra la pregunta abierta de la [v0.43](versiones/estudio_v43.md): ante necesidades vitales desiguales sostenibles (`nA + nB ≤ u`, `u / 2 < nB`), la cuota igualitaria ciega desprotege a la persona más vulnerable, mientras priorizar la subsistencia sobre las emisiones de lujo cubre ambos mínimos sin colapso, y la regeneración activa (`reg > 0`) amplía el margen común a `u + reg`.
- Separar exceso dañino (deber de reparar), cumplimiento justo dentro de cuota y regeneración neta negativa (generosidad supererogatoria que reduce sobrecargas previas, [v0.36](versiones/estudio_v36.md)) evita tanto la permisividad con el daño como la ruina de inocentes por deudas heredadas ([v0.39](versiones/estudio_v39.md)).
- Sustituir procesos sucios por limpios (`hL ≤ u < hS`) domina tanto a contaminar sin techo como a recortar bienestar vital; los márgenes preventivos verdes extra quedan en el pluralismo y la regeneración voluntaria en la libertad privada ([v0.42](versiones/estudio_v42.md)).

**Reforma prudente, caducidad normativa, portabilidad y segunda oportunidad** ([v0.51](versiones/estudio_v51.md)):
- Bajo incertidumbre, probar una reforma en una comunidad piloto con marcha atrás (`cRev < (n * T - 1) * d`) acota pérdidas y evita la ruina social frente a imponerla de golpe en toda la sociedad, asumiendo un coste explícito de retraso `(n - 1) * g` si resulta buena —y con el límite inverso de no demorar ante umbrales irreversibles inminentes ([v0.43](versiones/estudio_v43.md)).
- Incluso empezando en un Estado mínimo transparente (`L0 ≤ K`), acumular normas sin poda o con poda insuficiente (`p < a`) apaga la transparencia para el ciudadano en tiempo finito y vuelve a hacer posible la colusión ([v0.40](versiones/estudio_v40.md), [v0.46](versiones/estudio_v46.md)), mientras la poda ciega perfora el suelo mínimo: sólo la poda periódica acotada al suelo mínimo (`Lmin ≤ L0 ≤ K`, `a ≤ p`) preserva ambos límites en todo instante `t`.
- Ante monopolios nacidos del efecto de red ([v0.45](versiones/estudio_v45.md)), combinar interoperabilidad y portabilidad sin fricción (`cCambio = 0`) cancela la ventaja de tamaño y devuelve la competencia por calidad sin un regulador que fije precios, mientras un coste de cambio residual mantiene el encierro y un estándar técnico pesado expulsa al pequeño innovador ([v0.46](versiones/estudio_v46.md)).
- Cerrando el hueco de la [v0.39](versiones/estudio_v39.md), al cobrar deudas a un culpable proteger su mínimo vital y recobrar sobre el excedente durante varios periodos (`ing < T * (ing - mVital)`) recupera estrictamente más dinero incluso para la víctima que un embargo asfixiante, y un horizonte finito de segunda oportunidad evita la deuda perpetua sin caer en el perdón ciego; los plazos concretos de caducidad y segunda oportunidad quedan en el pluralismo razonable ([v0.42](versiones/estudio_v42.md)).

**Sistemas autónomos de IA: operador responsable, creador y estatuto moral** ([v0.52](versiones/estudio_v52.md)):
- Convertir una IA autónoma en persona jurídica aparte con capital limitado (`capIA < dano`) actúa como escudo de impunidad dejando daño sin reparar y exonerando al operador ([v0.38](versiones/estudio_v38.md), [v0.39](versiones/estudio_v39.md)), y ningún pago automático sin reconocimiento humano repara el daño moral; lo decisivo es exigir un operador identificable con solvencia o fondo compartido de actividad.
- Imponer tutela perpetua al laboratorio creador castiga modelos abiertos prudentes ante abusos imprevisibles, expulsa con su coste fijo a pequeños laboratorios blindando oligopolios ([v0.45](versiones/estudio_v45.md), [v0.46](versiones/estudio_v46.md)) y concentra poder unilateral ([v0.40](versiones/estudio_v40.md)); la regla por previsibilidad responsabiliza al creador por fallos o abusos previsibles sin eximir jamás al operador libre.
- La responsabilidad civil de operar una IA sobre terceros y el estatuto moral por precaución ante posible sintiencia ([v0.18](versiones/estudio_v18.md), [v0.43](versiones/estudio_v43.md)) son ejes independientes: imitar habla no otorga estatuto moral a una herramienta actual y una eventual sintiencia futura merecería protección pasiva al margen de figuras societarias.
- La exigencia de operador identificable con respaldo supera los cuatro filtros legales de la [v0.46](versiones/estudio_v46.md) (mientras la tutela obligatoria del laboratorio resulta ley sobrante) y encaja sin añadir pilares nuevos en el mapa de tres zonas ([v0.42](versiones/estudio_v42.md)), dejando el umbral de seguro o fondo previo obligatorio al pluralismo razonable.

**Auditoría crítica y endurecimiento de supuestos ([v0.53](versiones/estudio_v53.md)):**
- Al retirar los pagos fijos `(2, 1, 4)` de la [v0.40](versiones/estudio_v40.md) e incluir el coste personal de verificar y movilizarse (`costeOrg`), incluso con transparencia y revocación formales la dispersión de costes entre muchos ciudadanos (`D ≤ N * costeOrg`) vuelve a hacer posible la colusión `(corrupto, corrupto)`; sólo abaratar la vigilancia efectiva por debajo de `D / N` restaura `(honesto, honesto)` como único equilibrio (siempre que sigan activas transparencia y revocación).
- Retirar la suma interpersonal `u true + u false` oculta en la [v0.36](versiones/estudio_v36.md) (que prefería sacrificar a una persona hasta `0` para inflar la suma) y sustituirla por cuidado no aditivo (*leximin*) conserva el anonimato, protege al peor situado frente a cualquier suma y mantiene `(false, false)` como óptimo único y salida del choque de Sen sin sumar personas; además evita que el cuidado unilateral caiga a `0` (`(true, true)` con pago `1`), revelando una estructura de caza del ciervo que pide coordinación mutua.
- Al sustituir la comparación extrema de la [v0.44](versiones/estudio_v44.md) (precios infalibles frente a plan inmóvil) por precios con ruido y planes adaptativos con costes de gestión, los precios desperdician menos si y sólo si cometen menos errores de escasez (a igual gestión), y precios distorsionados pierden frente a un plan adaptativo: la ventaja de la v0.44 depende de la premisa empírica de conocimiento disperso, no de una imposibilidad lógica del plan.
- Al cruzar pilares separados en la [v0.42](versiones/estudio_v42.md), existe un marco que preserve a la vez garantías mínimas y transparencia si y sólo si `Lmin ≤ K` (con `K < Lmin` ningún nivel de leyes cumple ambos pilares); consolidar normas y ampliar la capacidad cívica de auditoría rompen la rigidez lineal de la [v0.51](versiones/estudio_v51.md); y al sustituir la tupla predefinida de la [v0.37](versiones/estudio_v37.md) por un centro adaptativo con coste de observación `cObs`, la subsidiariedad sólo vence a todos sus rivales cuando observar desde el centro cuesta (`0 < cObs`) y el suelo común cuesta menos que el daño que evita (`cSuelo < dVecino`).

**Frenos mínimos al crecimiento del poder y sus límites ([v0.54](versiones/estudio_v54.md)):**
- Sin asumir «voluntad del Estado» ni maldad general, cuatro mecanismos estructurales expanden poder o gasto: el efecto trinquete en crisis cuando las facultades de emergencia se retiran de forma incompleta (`r < e`, apagando la transparencia en crisis finitas); los privilegios concentrados con costes dispersos (`B < C` pero `costeLobby < B / m` y `C ≤ N * costeRes`, acumulando pérdida neta sin soborno); el atrincheramiento en cargos sin límite de mandato (`rEntr > 0`, superando en tiempo finito cualquier sanción fija `s`); y la holgura presupuestaria bajo monopolio «todo o nada» sin alternativa (`Cmin < B ≤ Vmax`, sin necesidad de robo personal).
- Cada mecanismo admite un freno mínimo comprobado —caducidad automática completa en emergencias (`r = e`), regla de generalidad y equivalencia fiscal, mandatos acotados combinados con responsabilidad recíproca posterior al cargo, y referencia comparada con salida creíble (`Calt + cSalida < Vmax`)—, y cada freno tiene un contramodelo real si se vuelve rígido: prohibir respuestas excepcionales o cortarlas en plena crisis activa empeora el daño; generalizar ayudas ante catástrofes localizadas beneficiosas (`C < B`) desperdicia fondos y las supermayorías ciegas bloquean medidas útiles; la hiperrotación multiplica la pérdida de experiencia y limitar mandatos sin rendición posterior incentiva el abuso en el último periodo (*lame duck*); y congelar a ciegas el aparato público perfora el suelo mínimo cuando crecen necesidades básicas reales (`E0 < Lmin' ≤ K`), confirmando que el objetivo es preservar una **franja sana plural** `[Lmin, K]` y no un punto único inmóvil.

**Conciencia bajo incertidumbre: brecha de precaución, hipótesis de origen, pistas sin sesgo biológico y cuidado escalonado ([v0.55](versiones/study_v55.md)):**
- Exigir una pista positiva rompe la seguridad epistémica (`Estudio18.Segura`) en cuanto algún mundo donde el ser siente carece de ella, mientras retirar todo criterio de descarte obliga a cualquier regla segura a protegerlo todo; sustituir el veto global `imita` por filtrado pista por pista impide que el habla imitada ciegue la conducta genuina, y separar `descartado`, `zonaDeDuda` y `pistaFiable` bajo tres hipótesis de origen anidadas (`soloBiologia`, `organizacionExigente`, `organizacionAmplia`) sitúa con honestidad a la IA compleja actual en `zonaDeDuda` bajo incertidumbre sobre el origen.
- Aplicar un filtro anti-engaño uniforme sobre habla, conducta flexible e indicadores internos anula las pistas fabricadas, retira al robot simple preprogramado la precaución activa (`dudaSuave`) y permite a sistemas sin cuerpo alcanzar `precaucionIntermedia` (una teoría fiable no biológica) y `precaucionAlta` (convergencia de dos o más teorías diagnósticas independientes que amplifican la razón de verosimilitud sobre la [v0.26](versiones/estudio_v26.md), mientras señales empatadas siguen empatadas).
- Puntuar el valor moral mediante pesos escalares `w * d` viola N2 ante sufrimientos iguales y permite que bastantes molestias leves superen cualquier daño grave; en su lugar, una escala ordinal de medidas (`NivelCuidado`) obliga a cuidar todo nivel no descartado fuera de choques reales, resuelve choques inevitables estrictamente por firmeza de la evidencia (con empates ciegos al sustrato) y mantiene completamente independientes la evitación del sufrimiento, la restricción del apagado/continuidad ([v0.14](versiones/estudio_v14.md)), la autonomía y la agencia moral ([v0.34](versiones/estudio_v34.md), [v0.43](versiones/estudio_v43.md)), junto con plena ortogonalidad `4 × 2` respecto a la responsabilidad civil del operador ([v0.52](versiones/estudio_v52.md)).

**Propiedad privada originaria sobre recursos naturales: exclusión unilateral, cláusulas de escasez, valor añadido y pluralismo justo ([v0.56](versiones/study_v56.md)):**
- La exclusión unilateral incondicional sobre un sitio natural finito no es conjuntamente realizable (`¬ Composible`) ni otorga permiso para forzar a terceros bajo `NoForzarSinDeber` ([v0.34](versiones/estudio_v34.md)); llegar primero (`precedeLlegada`) cumple anonimato y asimetría formales pero se abstiene en empates simultáneos y puede posponer necesidades vitales urgentes de quienes llegan después, mientras ninguna cadena de `n` transferencias limpias borra una apropiación inicial viciada (`origenLimpio = false`) y un único despojo rompe la pureza histórica.
- La cláusula lockeana se cumple bajo abundancia pero se satura inevitablemente en todo stock finito `S` tras `S / q` extracciones (`q ≥ 1`), comparar el resultado frente al caos (`bSin`) o frente a alternativas cooperativas (`bComp`) invierte el juicio, el acaparamiento suntuario en un recurso vital rompe la subsistencia mientras la prioridad vital cubre a todos ([v0.50](versiones/estudio_v50.md)), y las extracciones aisladas colapsan el bien común en `u + 1` sin límites sostenibles ([v0.43](versiones/estudio_v43.md)).
- Separar el valor natural no creado (`vNat`) del valor añadido por el trabajo (`vTrab`) prueba que una cuota acotada sobre la escasez pura deja estrictamente invariante el incentivo a mejorar y preserva el cálculo con precios ([v0.44](versiones/estudio_v44.md)), mientras gravar mejoras o sobrevalorar por encima de `vNat` destruye la viabilidad del proyecto y un valuador opaco o impune vuelve a hacer posible la colusión ([v0.40](versiones/estudio_v40.md), [v0.46](versiones/estudio_v46.md)); cuatro requisitos independientes (`esRegimenLegitimo`) se cumplen por igual bajo propiedad acotada, uso privado con renta natural y gestión común local dentro del mapa de tres zonas ([v0.42](versiones/estudio_v42.md)).

**Cuánto hay de cierto en las premisas: evidencia, vigilancia de todo el sistema, confianza y daño gradual ([v0.57](versiones/study_v57.md)):**
- Se contrastaron 30 premisas de hecho con datos publicados: 10 se sostienen, 16 a medias y 4 fallan como regla general. Un dato puede refutar una premisa, nunca el paso de las premisas a la conclusión. Un solo fallo refuta «siempre», un solo caso basta para «puede pasar» y «suele» queda abierto hasta conocer suficientes casos.
- Por encima de lo que un ciudadano puede vigilar (`K`), la honradez y la captura son ambas posibles ([v0.46](versiones/estudio_v46.md)). Prensa, auditores y jueces pueden subir ese techo hasta donde llegue el mejor vigilante fiable. Si todos están capturados, vuelve a `K`; sin revocación, la colusión sigue siendo posible; y sólo vigilantes con dueños distintos resisten la captura de un dueño cualquiera.
- Confiar sin promesa puede compensar en conjunto si lo devuelto supera lo adelantado, aunque alguien no devuelva nada; una promesa aceptada ([v0.24](versiones/estudio_v24.md)) protege cada caso concreto.
- Si el daño crece desde el primer acto en vez de aparecer a partir de un umbral ([v0.43](versiones/estudio_v43.md)), ninguna cantidad es inofensiva: cuánto aceptar se decide entre todos, y el límite compartido hace falta en los dos casos.

**Cuándo hace falta un Estado: el hueco, la reputación, los bienes públicos, los jueces y el control del poder ([v0.58](versiones/study_v58.md)):**
- Si se busca que nadie gane haciendo daño a otro, un poder obligatorio hace falta exactamente donde los medios voluntarios (moral, exclusión y defensa limitada) dejan más casos sin cubrir de los que una sociedad acepta. Cuánto miden los huecos es un hecho; cuántos casos aceptar es una elección. Para unir dos sociedades basta el mayor de sus dos poderes, no la suma, y cada unidad de freno voluntario ahorra una unidad de poder.
- En un grupo grande, la reputación falla porque la noticia no viaja, no por el tamaño en sí. Si la noticia llega a un número fijo de personas, la reputación deja de bastar a partir de un tamaño exacto. Si llega a una de cada `c`, la condición `g * c < b * n` basta a cualquier tamaño. Y los grupos que responden por sus miembros pueden cubrir cualquier población si los tratos futuros valen más que engañar una vez (`g < b * n`).
- Que nadie paga por voluntad propia lo que beneficia a todos vale para quienes deciden por separado. Una promesa que sólo se cobra si firma gente suficiente, y que, si no, se devuelve con una prima, hace que el único resultado estable sea alcanzar su mínimo, siempre que ese mínimo valga para cada cual más de lo que cuesta. No reúne nada más allá de ese mínimo, y alguien puede beneficiarse sin pagar.
- Un juez aceptado acaba con la venganza sin usar la fuerza: con una medida común no queda nada que responder. Y una red de jueces que mantiene la paz no tiene por qué convertirse en un Estado: puede cerrar siempre el mercado si y sólo si nadie gana más vendiendo por debajo del precio común, o entrando, que ignorando un fallo.
- A quien tiene ese poder también hay que controlarlo. Si la tentación no disminuye con el poder, las dos cosas son posibles a la vez si y sólo si se puede controlar el poder más pequeño que basta. De ahí sale la franja sana de la [v0.53](versiones/estudio_v53.md): su suelo es el mayor hueco y su techo, el mayor poder que se puede controlar.
- De 15 preguntas de hecho contrastadas con estudios publicados, 2 hablan a favor de la necesidad, 3 en contra y 10 dependen de las condiciones. Los datos no zanjan la cuestión.

**Qué Estado: valores, quién paga, rivales y cuántas manos ([v0.59](versiones/study_v59.md)):**
- La lógica no decide qué Estado es deseable, pero sí muestra adónde lleva cada valor. Se comparan tres: uno que sólo pagan quienes quieren, uno que protege a todos y otro que además garantiza un mínimo. Si ninguno de los números en juego es cero, quien pone primero no obligar a nadie elige el primero; quien pone primero proteger y después no obligar, el segundo; y quien pone primero el mínimo, o justo después de proteger, el tercero. Cuánta gente hay a cada lado no cambia esas respuestas: sólo le importa a quien suma personas. Un Estado es el mejor para todos los valores sólo cuando obligar no sirve de nada o no hace falta.
- Cuando sólo cada cual sabe cuánto vale para sí la protección, hay cuatro cosas que no caben juntas por encima del valor más bajo: que todos la sigan disfrutando, que mentir nunca convenga, que nadie salga perdiendo y que se cubra el coste. Renunciar a cualquiera de ellas es una salida, y cada una tiene su precio. Eximir a quien objeta no da a nadie motivos para mentir si y sólo si lo que aporta a cambio le cuesta lo mismo que la cuota.
- La protección se puede pagar sin forzar a nadie hasta un techo exacto: lo que se debe por daños, la escasez natural que cada cual se queda, lo que todos ganan como mínimo y lo que algunos dan por conciencia. Por encima, alguien paga más que lo que debe y lo que gana juntos. Y la protección no puede vivir de las multas: la sanción que cubre todos los casos no recauda nada.
- Prohibir a un protector reduce las víctimas si y sólo si daña a más gente de la que sólo él protege, y esto vale también para el Estado. Prohibir las conductas dañinas es siempre al menos tan bueno como prohibir a todos los rivales, para quien cuenta las víctimas y los inofensivos prohibidos.
- Lo que tiene que ser una es la ley, no la mano que la aplica. Con `2 * t + 1` manos, de las que `t + 1` tienen que estar de acuerdo, se aguantan `t` fallos cualesquiera: tres manos aguantan uno, y una o dos no aguantan ninguno. Un poder dividido así puede cubrir además huecos que un solo poder controlado no podría. Pero el dinero que los ciudadanos no pueden retirar le quita un freno.
- Hasta ese techo, N1–N5 no ponen objeción, si la escasez natural se debe, si lo que se debe puede gastarse en proteger y si no cuenta como forzado quien gana al menos lo que paga. Por encima, cobrar a quien no daña a nadie necesita una premisa más (juego limpio, un deber exigible de socorro o una decisión entre iguales), y el estudio no elige entre ellas. De 17 preguntas de hecho contrastadas con estudios publicados, 8 se responden que sí, 3 que no y 6 dependen de las condiciones.

**Qué tamaño de Estado: fines, datos, funciones, gasto y límites ([v0.60](versiones/study_v60.md)):**
- Cada fin (seguridad, libertad, igualdad, crecimiento o lo que quiere cada persona) puede tener su propio tamaño mejor. Cualquier tamaño entre el más bajo y el más alto de ellos es el mejor para algún valor que cuente todos los fines, y todo lo que queda fuera es peor para todos. Sólo queda un tamaño si todos los fines quieren el mismo. Una votación sí da uno: el que como mucho la mitad subiría y como mucho la mitad bajaría. Pero si se votan a la vez leyes y gasto, puede no haber ninguno que resista todas las votaciones.
- Para un solo fin, los datos descartan un tamaño sólo si muestran, más allá de lo que explica el error, una bajada en el camino hacia él o una subida después. Sólo queda uno si se probaron los tamaños contiguos. Comparar países puede descartar el bueno, porque los países se diferencian en mucho más que el tamaño.
- «¿Cuántas funciones?» casi no tiene respuesta que valga para todos. «¿Cuáles?» tiene una parte: hacer las que alivian a alguien y no obligan a nadie, dejar las que obligan a alguien y no alivian a nadie, y cambiar cada una de las demás por otra mejor, si la hay. Esto vale si las funciones no dependen unas de otras. Si dependen, una reforma a medias puede ser peor que ninguna.
- El poder que hace falta para proteger no crece con el número de personas, y el dinero para garantizar un mínimo sí. Si hay costes fijos, ningún porcentaje de la renta es el suelo exacto de dos poblaciones. Pagar varias funciones juntas no obliga a más gente que pagarlas una a una, y a menudo obliga a menos, pero también esconde mejor las que no valen nada.
- Un límite al tamaño sólo funciona si no deja salida: con un tope sólo al gasto, la misma función puede seguir como una orden a otros, como deuda o fuera del presupuesto. Un tope a lo que la gente paga en total, pague quien pague, sí lo limita.
- De 20 preguntas de hecho contrastadas con estudios publicados, 5 se responden que sí, 5 que no y 10 dependen de las condiciones. Los países muy desarrollados gastan a través del Estado entre el 21 % y el 58 % del PIB, y los estudios no se ponen de acuerdo en la mejor cifra. Ninguna fuente encontrada demuestra un tamaño óptimo para un Estado entero.

La página [¿Hace falta un Estado?](STATE.es.md) une estas tres partes en una respuesta corta.

**¿Cambia el idioma las conclusiones? ([v0.61](versiones/study_v61.md)):**
- El estudio fija qué significan sus palabras clave. En los siete idiomas, diez de ellas tienen además otros sentidos corrientes, y no son los mismos en cada idioma: el catalán *poder* también significa «tener permiso», el alemán *Autorität* significa prestigio y no mando, y el español *conciencia* también significa conciencia moral. Cada resultado se lee con la palabra que usa su propia frase en cada idioma. Leída con todos los sentidos de esa palabra (la lectura amplia), cambian tres resultados. No cambia la lógica, sino lo que dice la frase.
- Con la lectura amplia, «deber implica poder» deja de descartar deberes imposibles en cinco de los siete idiomas, porque la palabra para «poder» también significa «tener permiso», y eso ya lo da cualquier moral coherente. Los diccionarios definen el español *poder* y el chino 能 solo como «ser capaz», y allí el resultado se mantiene. En el uso corriente, el español *poder* también da permiso («puedes salir»), pero la Real Academia no recoge ese sentido en el verbo; si se cuenta, el español se une a los otros cinco. En los demás, «un ser incapaz de seguir normas no es agente moral» solo se sigue cuando «poder» significa «ser capaz».
- En español, catalán y francés, con la lectura amplia, el cuidado voluntario hacia todo ser «con conciencia» alcanza también a seres que siguen normas y no sienten nada.
- Los títulos enfrentados que «dan autoridad» hacen incoherente una moral solo si autoridad significa mando. Con la lectura amplia, también como prestigio, no lo hacen, y el alemán *Autorität* no tiene ningún sentido de mando.
- Otros dos resultados cambiarían solo con otra redacción u otra lectura de una entrada. Con la lectura amplia, el silencio contaría como consentimiento en catalán y francés si el estudio usara allí la palabra para consentimiento en vez de la palabra para aceptación. Y «poder hacer algo no da derecho a hacerlo» sería falsa en catalán si *dret* significara también capacidad. Donde las palabras para «poder» y «derecho» comparten un sentido (en todos los idiomas salvo el español y el chino), leer ambas con él hace falsa esa frase.
- Los demás resultados se mantienen con cualquier sentido, porque sus pruebas no usan lo que la palabra significa. Respaldan estas lecturas 209 filas de siete diccionarios, con el número de cada sentido: cinco se citan literalmente, y la Real Academia y Merriam-Webster se resumen.

**¿Qué hace justa a una sociedad? ([v0.62](versiones/study_v62.md)):**
- La definición de cuatro puntos del apartado 1 se puede cumplir, y ningún punto sobra: para cada uno hay una sociedad que cumple los otros tres y falla en él. Los nombres no cuentan: cambiar quién es quién nunca cambia el veredicto.
- Hay cuatro razones válidas para imponer una carga: la persona la aceptó de verdad; frena, dentro de límites, un daño que ella causa o amenaza con causar; repara, dentro de límites, un daño que causó ella o una actividad que comparte; o es una aportación común de su propia sociedad, que no pasa del umbral fijado y le deja lo vital. Cuidar de quien no puede decidir sería la quinta, y aquí es solo una hipótesis.
- Se compara con otras ideas en los mismos 18 casos. Mirar solo la suma acepta sacrificar a una persona. Mirar solo a quien está peor prohíbe ayudar a los tuyos con tus medios. Prohibir solo la fuerza acepta un «lo tomas o te quedas sin lo vital». Ponerse en el lugar del otro no frena al fanático que aceptaría también para sí la carga que impone. Los casos los eligió el estudio, y cuatro no se apoyan en sus premisas: muestran si la definición encaja, no si es la verdadera.
- «Aceptable» quiere decir poder decir que no: quien rechaza una oferta conserva otra que paga lo vital. Una parte ya la pide la regla de los acuerdos válidos, y el resto es una premisa nueva. Si cada sociedad pudiera fijar el mínimo en cero, no pediría nada. Si se exigieran las mismas oportunidades para todos, una familia no podría ayudar a los suyos.
- Cualquier umbral de lo obligatorio es compatible con la justicia, y subirlo, con las mismas cargas, nunca vuelve injusta a una sociedad justa. Los cuatro puntos no dependen de él.
- Respetar a otras sociedades es el primer punto aplicado a los de fuera. La definición está hecha para que se pueda exigir siempre, haga obligatorio lo que haga cada una en su casa. Criticar se puede, y también frenar, dentro de límites, a quien daña a otros.
- De la sociedad modelo de la [v0.42](versiones/estudio_v42.md) se pudieron comprobar dos piezas: qué cobra el fondo común y cómo se paga a la víctima. Las dos cumplen los puntos 1, 2 y 4. De las oportunidades no dice nada, así que en esa parte es justa si, y solo si, sus miembros pueden decir que no.
- Una consecuencia incómoda: según esta definición, una sociedad que abandona a una persona adulta que no puede valerse no es injusta, sino poco solidaria. El punto 3 pide oportunidades, y esa persona no puede usarlas. Quien lo vea poco está pidiendo un quinto punto.

**¿Hablar como una persona demuestra que se siente? El test de Turing ([v0.63](versiones/study_v63.md)):**
- Superar la prueba demuestra que se siente solo si nadie puede superarla sin sentir, y suspenderla demuestra lo contrario solo si nadie que sienta puede suspenderla. Un bebé y un perro suspenderían. Que algo pueda superarla sin sentir es un supuesto: lo rechaza quien sostiene que sentir es simplemente comportarse así.
- Superarla tampoco es siempre un indicio. Dentro de un mismo grupo, si superarla cuenta a favor, suspenderla cuenta en contra. Donde todos la superan, o todos la suspenden, la prueba no dice nada.
- Si se juzga a la vez a personas y a máquinas que aprendieron a hablar por imitación, superarla cuenta a favor solo si las personas la superan más a menudo que las máquinas que no sienten, y en contra si la superan menos. Lo que entonces ayuda a adivinar es quién es una persona. Cuanto mejor es la imitación, menos dice a favor.
- Superarla o suspenderla no cambia, por sí solo, el cuidado que se debe. La prudencia ante la IA actual viene de no poder descartar que sienta, no de que hable bien. Un habla que no se hubiera aprendido de quienes sienten sí contaría como señal.

## 9. La intuición como indicio

Una intuición sólo sirve como pista de una verdad si acierta más donde esa verdad se cumple. Si brota sólo de la evolución o la cultura sin seguir la verdad, no cuenta como prueba por mucha gente que coincida. Sólo sirve si su origen sigue la verdad, si responde a ella aparte de su origen o si coinciden fuentes independientes —y nada de eso se comprueba usando sólo más intuiciones ([v0.26](versiones/estudio_v26.md)).

## 10. Dios, la verdad y el bien

- **Sobre Dios** ([v0.27](versiones/estudio_v27.md)–[v0.29](versiones/estudio_v29.md)): ni su existencia ni su imposibilidad están demostradas. El mal no contradice a un Dios bueno si criaturas libres pueden elegir mal; saberlo todo no exige meter todas las verdades en un solo conjunto; y pensar en un ser que no puede faltar no decide si existe o falta. No poder negar a Dios tampoco prueba que exista. Que haya bienes objetivos encaja mejor con Dios que con negar todo valor, pero no mejor que con un bien real sin Dios. **El estudio no afirma ni niega a Dios.**
- **Verdad y deducción** ([v0.27](versiones/estudio_v27.md), [v0.28](versiones/estudio_v28.md)): negar que exista alguna verdad se contradice solo. Deducir saca consecuencias nuevas de lo que ya sabes, pero no fabrica las primeras premisas; pasar de un bien objetivo a un deber objetivo necesita un puente explícito (aquí, N1 a N5).
- **Qué significa «bueno» y «lo mejor»** ([v0.29](versiones/estudio_v29.md)–[v0.32](versiones/estudio_v32.md)):
  - Que lo bueno sea mejor que lo malo no convierte en bueno al mal menor ni asegura que exista una opción perfecta por encima de todas.
  - Exigir que «todo lo mejor sea bueno» borra el mal menor y acaba llamando bueno a lo menos malo cuando sólo hay opciones malas.
  - Conviene separar «el mejor bien conocido» (siempre bueno, aunque puede no existir si hay empates o bienes incomparables) de «lo menos malo entre lo conocido» (que cambia en cuanto conoces algo mejor). El juicio sigue siendo objetivo si usa la misma vara para todos, aunque cada persona conozca opciones distintas.

## 11. Lo que queda abierto

- Elegir entre el salto entre gravedades, la dependencia del menú o la suma al comparar daños distintos.
- Justificar el paso de las razones propias a las ajenas sin añadir premisas discutibles.
- El valor moral de las vidas futuras posibles, cómo trazar empíricamente la línea entre necesidad vital y consumo prescindible según clima y cultura, y cómo medir capacidades reales de absorción en ecosistemas no lineales.
- Cómo decidir con prudencia bajo incertidumbre y dónde fijar el umbral entre ayudar y sacrificarse.
- Una vía hacia verdades morales distinta de la intuición.
- Qué peso inicial dar a cada hipótesis sobre Dios y cómo leer exactamente «bueno» frente a «mejor».
- Cómo elegir entre varias opciones buenas que empatan o no se dejan comparar en una sola escala, y cómo valorar la proporcionalidad de un daño colateral sin una medida única.
- Cómo justificar la regla puente de «no forzar a quien no debe» y qué hacer en empates simétricos cuando no actuar tiene coste.
- Si una máquina puede hablar de lo que siente sin haberlo aprendido de quienes sienten, cómo comprobarlo, y si sentir es algo más que comportarse de cierta manera ([v0.63](versiones/study_v63.md)).
- Si un culpable merece algo más que reparar lo que hizo; quién fija el umbral de lo obligatorio, y cómo; quién juzga que un daño se frena «dentro de límites», sobre todo entre sociedades; cómo medir una alternativa real en un país; y dónde empieza y acaba el cuidado de quien no puede decidir ([v0.62](versiones/study_v62.md)).
- Si otra persona, otros diccionarios (el Wikcionario, por ejemplo, sí da a *poder* un sentido de permiso), las palabras que el registro aún no cubre («aceptación», el verbo «forzar») y los otros ocho idiomas agruparían los sentidos de otro modo ([v0.61](versiones/study_v61.md)).
- Cuál es el mejor tamaño del Estado para cada fin en un país real, cuánto dependen unas funciones públicas de otras, cómo medir lo que las normas cuestan a la gente, pague quien pague, y cómo probar tamaños contiguos sin dañar a nadie ([v0.60](versiones/study_v60.md)).
- Cuánta gente deja sin cubrir, obliga a pagar o deja por debajo de un mínimo cada tipo de Estado; cuánto suma la escasez natural y qué parte es natural de verdad; y qué premisa, si la hay, permite cobrar por encima del techo a quien no daña a nadie ([v0.59](versiones/study_v59.md)).
- Cómo medir los huecos de una sociedad real antes de intentar cerrarlos, y si lo que funciona en un laboratorio, un mercado o un valle funciona en un país ([v0.58](versiones/study_v58.md)).
- Cómo medir lo que puede vigilar un ciudadano, un periódico o un tribunal, si la captura depende del techo del ciudadano o del techo de todo el sistema, y si lo observado en unos pocos países vale en otros ([v0.57](versiones/study_v57.md)).
- Cómo auditar y valorar con limpieza la escasez natural pura sin captura ni exceso burocrático cuando los precios mezclan suelo y mejoras, cómo reparar despojos históricos cuando ya no viven víctimas ni perpetradores originales sin abrir inestabilidad perpetua, y cómo coordinar rentas y topes transfronterizos sobre bienes comunes globales sin crear una autoridad mundial sin control ([v0.56](versiones/study_v56.md)).
- Qué hipótesis sobre el origen de la conciencia (`soloBiologia`, `organizacionExigente` o `organizacionAmplia`) rige en la realidad, cómo auditar si indicadores internos en futuras arquitecturas de IA surgieron de manera genuina y no como artificio de entrenamiento o evaluación, y cómo calibrar en cada sociedad plural los umbrales entre `dudaSuave` y `precaucionIntermedia` ([v0.55](versiones/study_v55.md)).
- Cómo calibrar empíricamente la tasa de atrincheramiento frente a la curva de aprendizaje en distintos cargos públicos, cómo evitar el bloqueo partidista al renovar una emergencia real sin vaciar la caducidad automática, cómo abaratar la salida territorial para personas con menos recursos y cómo auditar presupuestos en servicios sin referente comparable cercano ([v0.54](versiones/estudio_v54.md)).
- Cómo diseñar intermediarios de auditoría cívica (prensa, organismos independientes, alertas automáticas) que bajen el coste ciudadano de vigilar (`costeOrg`) sin abrir nuevos focos de captura, cómo salir de trampas de coordinación bajo cuidado no aditivo sin fuerza ni autosacrificio, cómo medir empíricamente los errores de precios frente a planes adaptativos en mercados distorsionados y cómo actuar cuando las garantías técnicas necesarias rebasan temporalmente la capacidad ciudadana de auditoría ([v0.53](versiones/estudio_v53.md)).
- Cómo trazar en la práctica los casos dudosos entre accidente imprevisible e imprudencia, cómo auditar en incidentes de IA qué parte proviene del diseño base y cuál del despliegue, cómo gestionar monopolios naturales físicos de infraestructura única (donde no basta la portabilidad digital) sin captura ni ahogar la innovación, cómo calibrar empíricamente los plazos de caducidad normativa, los costes de reversión y dónde deja de bastar la confianza informal, cómo estimar en casos límite cuándo una campaña todavía pacífica amenaza la solidez institucional o rebasa el contraargumento público, qué mecanismos de consenso abierto minimizan a la vez concentración e impacto sobre bienes comunes y cómo diseñar oráculos resistentes a sobornos, y la frontera práctica entre asunto local y efecto sobre terceros.

## 12. Cómo leer el detalle

Cada entrega, en [`versiones/`](versiones/README.md), incluye cuatro piezas:
- el **desarrollo**, con la pregunta, los modelos, los resultados y sus fuentes;
- la **auditoría**, con las premisas de cada resultado y qué falla al retirarlas;
- las **pruebas** en Python;
- y el **registro** de lo ejecutado.

Las demostraciones en Lean están en [`lean/`](lean/Estudio.lean). El [README](README.es.md) recoge las fuentes principales.
