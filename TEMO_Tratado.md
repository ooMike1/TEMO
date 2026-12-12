# TEMO · Síntesis

**Estudio formal y comprobable de la ética (sigla original: Teoría Existencial de la Moral Objetiva). Estado tras la v0.42, 12 de diciembre de 2026.**

*Autoría: Miquel Rodríguez Gámez (`ooMike1`), investigación construida sobre la obra de los autores citados y desarrollada en diálogo con asistentes de IA.*

Este documento resume el estado actual de este **estudio formal y comprobable de la ética**: qué principios se contradicen solos, qué actuaciones se sostienen una vez elegidas unas premisas explícitas, dónde cae la frontera —y dónde se solapan— lo objetivo y lo subjetivo en la moral, y qué queda abierto. Cada sección remite a las versiones que contienen las demostraciones, las auditorías y las fuentes. Los resultados principales se comprueban juntos en [`lean/TEMO.lean`](lean/TEMO.lean).

## 1. La teoría

**Conceptos.**
- La conciencia es la capacidad de experimentar. La autopercepción es su dimensión reflexiva.
- No todo ser sintiente es agente moral.
- La voluntad requiere autodirección, no plena autonomía material.
- Una capacidad no equivale a un derecho.
- Imaginar algo no equivale a desearlo, aprobarlo ni hacerlo. Conocer el mal no exige experimentarlo ni cometerlo.

**El bien.** Incluye la continuidad de la experiencia consciente, el bienestar, la autonomía y la integridad. La TEMO no acepta una medida única que valga para todo, ni la comparación numérica del bien de unas personas con el de otras.

**La justicia.** Exige consideración imparcial y limita los medios. El beneficio agregado, la necesidad o el conocimiento no dan por sí solos autoridad sobre otros. La teoría distingue nociones que suelen confundirse:
- defenderse y someter a otro;
- el consentimiento;
- los derechos negativos y los positivos;
- el deber y la exigibilidad;
- y el permiso para usar la fuerza.

Asumir un mal menor no da derecho a imponerlo.

**Las normas.** La [v0.4](versiones/TEMO_Tratado_v04.md#22-núcleo-normativo-mínimo-propuesto) propuso cinco, como candidatas revisables:

- **N1. Consideración experiencial.** El sufrimiento cuenta como razón para reducirlo, salvo razones en contra. El bienestar y la continuidad deseada cuentan a favor.
- **N2. Imparcialidad.** Experiencias igual de adversas reciben igual consideración. Nadie tiene privilegios sólo por ser quien es.
- **N3. No sometimiento arbitrario.** Nadie puede sustituir por sus propios fines la dirección que otro da a su existencia sin una justificación independiente. El beneficio agregado no basta para justificarlo.
- **N4. Consentimiento válido.** Un acuerdo exige competencia, información, aceptación libre y posibilidad de rechazarlo, y debe respetar los derechos de terceros.
- **N5. Defensa limitada.** Se admite defender a uno mismo o a otro, con condiciones.

Son propuestas normativas, no verdades demostradas. Las voluntades reales saben poco y pueden poco. El ideal orienta, pero no garantiza que todos lleguen a coincidir.

**Núcleo y propuestas.** La [v0.33](versiones/TEMO_Tratado_v33.md) separó lo que una moral objetiva no puede negar sin mandar a alguien una cosa y su contraria, porque los títulos chocan de hecho. Forman ese núcleo:
- una capacidad no equivale a un derecho, si el derecho es una pretensión;
- la necesidad, el conocimiento o un beneficio mayor que no hacer nada no dan por sí solos autoridad sobre otros;
- asumir un mal menor no da derecho a imponerlo;
- la justicia limita los medios: un fin bueno no basta para cualquier medio;
- la primera frase de la N3 en su lectura de no deber obedecer;
- en la N4, la aceptación libre, la posibilidad de rechazar y el respeto a los derechos de terceros;
- imaginar algo no equivale a aprobarlo.

La [v0.34](versiones/TEMO_Tratado_v34.md) acota y amplía ese núcleo en cuatro direcciones:
- **De no obedecer a no forzar:** la v0.33 sólo probó que nadie debe obedecer un título enfrentado; pasar a que esté prohibido forzarlo (la otra mitad de la N3) exige la premisa puente «no forzar a quien no debe», y la lógica sola siempre admite la moral vacía.
- **Anonimato:** al cruzar coherencia con que los nombres no importen ([v0.7](versiones/TEMO_Tratado_v07.md)), cae el privilegio de un solo tirano y ninguna precedencia anónima puede desempatar un choque simétrico, aunque siguen cabiendo rasgos arbitrarios (la N2 sustantiva sigue aparte).
- **Deber implica poder y dilemas:** con mundos posibles, «deber implica poder» demuestra que un ser incapaz no es agente moral, pero sin aglomeración siguen cabiendo dilemas; con aglomeración se obtiene la coherencia de la v0.33 y el bloqueo de promesas incompatibles.
- **Choques entre varias personas:** exigir que todos puedan cumplir a la vez sus deberes en un mismo mundo (realizabilidad conjunta) extiende el núcleo a conflictos entre personas distintas —como cruzar a la vez un puente estrecho— que la v0.33 no detectaba.

El resto sigue como propuesta, porque negarlo no lleva a contradicción: lo que cuenta como bien, la falta de una medida común, la N1, la N2, la N5, la premisa puente de no forzar, el amor universal práctico ([v0.36](versiones/TEMO_Tratado_v36.md)) y los demás conceptos. Las propuestas no pueden llamarse objetivamente las mejores conocidas, porque falta un juez común; el núcleo lo comparte cualquier moral objetiva coherente.

**La frontera entre lo objetivo y lo subjetivo.** Visto en conjunto —y comprobado formalmente como un sistema único en la [v0.42](versiones/TEMO_Tratado_v42.md)—, la investigación distribuye la moral en tres zonas:
- **Zona objetiva (no depende de ningún sujeto particular):** la lógica, que exista alguna verdad ([v0.27](versiones/TEMO_Tratado_v27.md)), los límites de autoridad que impiden contradicciones, tiranías y mandatos imposibles o incompatibles ([v0.33](versiones/TEMO_Tratado_v33.md), [v0.34](versiones/TEMO_Tratado_v34.md)), y las consecuencias estructurales de cooperar, entrometerse, cuidar, descentralizar, repartir riesgo, controlar el poder o separar esfera privada y cargo común ([v0.35](versiones/TEMO_Tratado_v35.md)–[v0.41](versiones/TEMO_Tratado_v41.md)).
- **Zona de solapamiento (nace en sujetos, pero fija hechos o ataduras objetivos):** el sufrimiento y el bienestar ([v0.4](versiones/TEMO_Tratado_v04.md), [v0.7](versiones/TEMO_Tratado_v07.md)), que sólo existen vividos por alguien pero no cambian según la aprobación del observador; el consentimiento, la confianza y los vínculos legítimos nacidos de aceptación o dependencia creada ([v0.24](versiones/TEMO_Tratado_v24.md), [v0.25](versiones/TEMO_Tratado_v25.md), [v0.41](versiones/TEMO_Tratado_v41.md)), que nacen de actos concretos y pasan a atar objetivamente; la prudencia o lo mejor conocido ([v0.22](versiones/TEMO_Tratado_v22.md), [v0.32](versiones/TEMO_Tratado_v32.md)), donde el criterio es común pero lo conocido y lo posible varían según cada sujeto; y la responsabilidad por daño, el riesgo compartido y la vigilancia recíproca ([v0.38](versiones/TEMO_Tratado_v38.md)–[v0.40](versiones/TEMO_Tratado_v40.md)), que cruzan el daño efectivo y las reglas comunes con el reconocimiento, la previsibilidad, la transparencia y la revocación ejercida por los afectados.
- **Zona subjetiva (donde la lógica no decide ni debe invadir):** los proyectos propios, la elección de vínculos afectivos y el cuidado preferente con recursos propios dentro de los límites de justicia ([v0.36](versiones/TEMO_Tratado_v36.md), [v0.41](versiones/TEMO_Tratado_v41.md)), la generosidad por encima del deber, la elección entre bienes justos incompatibles ([v0.22](versiones/TEMO_Tratado_v22.md)) y el compromiso inicial de la voluntad con las propuestas con contenido (N1–N2, no forzar y amor universal).

## 2. El método

La investigación no busca demostrar la TEMO a cualquier precio, sino averiguar en qué condiciones vale y dónde falla.

- **Clasificar.** Cada enunciado es una definición, un supuesto descriptivo, una premisa normativa, un teorema, un contramodelo, una comprobación finita o una conjetura abierta. Se separa lo que es casi definicional de lo sustantivo.
- **Buscar contramodelos.** Un contramodelo cumple las premisas que conserva y aun así la conclusión falla. Así se ve qué premisa hace falta.
- **Comprobar.** Lean 4 comprueba las demostraciones, y Python repite los modelos finitos caso por caso. Cada versión tiene una auditoría con las premisas de cada resultado y un registro de lo que se ejecutó.
- **Registrar los supuestos.** La [v0.9](versiones/TEMO_Tratado_v09.md#7-registro-de-supuestos) reunió los supuestos en una lista única, y cada versión posterior añade los suyos.

## 3. De mis razones a las tuyas

Conocer un perjuicio no basta para evitarlo. Un agente puede reconocerlo, tenerlo en cuenta y aun así preferir la acción que lo causa. Y que un resultado sea mejor para el conjunto no establece quién está autorizado a decidir por quién. ([v0.6](versiones/TEMO_Tratado_v06.md))

Supongamos que al principio sólo se reconocen las razones de cada uno ante su propio sufrimiento. Entonces la lógica, perseguir los propios fines y tratar igual los casos que sólo cambian de nombre no añaden ninguna otra razón, sea cual sea la población. Una razón para un tercero exige algo más. ([v0.7](versiones/TEMO_Tratado_v07.md))

Hay cuatro argumentos que intentan dar ese paso: la identidad personal, el fundamento de la razón, la interpelación y la exigencia. Cada uno añade una premisa, y la v0.9 fija hasta dónde llega cada cual. ([v0.9](versiones/TEMO_Tratado_v09.md))

La v0.8 mostró que la prudencia y el altruismo exigen pasos formales del mismo tipo. Precisó además cuatro cosas:
- cuándo cuenta el número de personas rescatadas;
- cuándo puede presumirse el consentimiento para socorrer a quien no puede responder;
- cuándo el silencio vale como aceptación;
- cuándo prever un conflicto obliga a actuar a tiempo.

([v0.8](versiones/TEMO_Tratado_v08.md))

## 4. Daños de distinta gravedad

¿Cómo comparar daños de distinta gravedad sin sumar los de personas distintas? Lo que la TEMO ya aceptaba sólo decide la dominancia. Para ir más allá hay tres salidas, y cada una tiene un coste:
- dejar que bastantes daños leves superen a uno grave;
- admitir un salto entre gravedades;
- o renunciar a la transitividad.

([v0.10](versiones/TEMO_Tratado_v10.md))

El salto puede justificarse como una diferencia de clase, pero eso exige dos cosas. Ningún daño de la clase baja puede ser más grave que uno de la alta, y hace falta la premisa de que la clase impide sumar. Con ellas, todo el peso recae en un solo par de daños. ([v0.11](versiones/TEMO_Tratado_v11.md))

La reparación, entendida como compensación, justifica esa clase sin comparar a unas personas con otras. Pero necesita que un daño más grave nunca sea más fácil de compensar, y sólo llega hasta donde llegan los medios. ([v0.12](versiones/TEMO_Tratado_v12.md)) Y sólo sirve que pague quien consiente de verdad. ([v0.13](versiones/TEMO_Tratado_v13.md))

Si una muerte pesa por el futuro que quita, entre dos muertes que quitan casi lo mismo sólo hay un pequeño paso. Con transitividad, una clase que impide sumar contiene entonces todas las muertes o ninguna. La clase sólo se conserva si la pretensión de seguir vivo se mide por la voluntad de vivir. ([v0.14](versiones/TEMO_Tratado_v14.md))

Que el universo contenga conciencia sólo vale a través de quienes la tienen. Darle un valor propio sin límite hace que lo que se debe a alguien dependa de seres a los que ninguna opción afecta. ([v0.15](versiones/TEMO_Tratado_v15.md))

Hay otra salida: que qué daños cuentan dependa de la distancia entre ellos. Así se dejan fuera de la suma las muertes largas, pero siempre hay algún menú en el que lo elegido depende de qué otras opciones se ofrecen. ([v0.16](versiones/TEMO_Tratado_v16.md))

## 5. Pactos y terceros

Si el consentimiento es el único criterio, un cártel sin fuerza ni engaño es lícito. Para condenarlo hay que admitir que un pacto puede ser injusto aunque cada uno de sus actos sea lícito por separado. Hay cuatro criterios que lo admiten, y cada uno tiene su coste:
- **No dañar a terceros** condena también la competencia.
- **El precio justo,** medido por el que daría la competencia, impide inventar lo que cuesta inventar.
- **El juego limpio** depende de la regla que se tome.
- **Pactar fuera del margen del mercado** condena igual al sindicato.

([v0.17](versiones/TEMO_Tratado_v17.md))

## 6. Saber, decir y cambiar de opinión

**Qué puede saberse.**
- Cuando la experiencia no decide, dar por cierto lo que nadie ha refutado lleva a aceptar a la vez una afirmación y su contraria.
- Una señal sólo es indicio si es más frecuente donde la afirmación es verdadera.
- La experiencia decide la propia conciencia, si creer que se siente exige sentir. La conciencia ajena no la decide: atribuirla exige un puente que ningún experimento comprueba.
- Tratar como alguien que puede sentir a quien la experiencia no descarta es la regla de precaución, la más estrecha de las reglas seguras.

([v0.18](versiones/TEMO_Tratado_v18.md))

**Transmitir lo sabido.**
- El saber sirve al fin de quien lo tiene: acerca al bien a quien lo quiere y al daño a quien quiere dañar.
- Para quien la oye, toda la verdad nunca es peor que una mentira, porque mentir es decidir por él.
- Una verdad suelta, entre creencias falsas, puede empeorar una elección. Y la verdad dicha a un agresor puede dañar a su víctima.

([v0.20](versiones/TEMO_Tratado_v20.md))

**Saber gratis.** Para quien decide bien, saber algo gratis nunca empeora lo que cabe esperar, como probó Good. Pero puede empeorar el resultado en un caso concreto. ([v0.29](versiones/TEMO_Tratado_v29.md))

**Cambiar de opinión.** Mantener una preferencia sólo va contra la razón en un caso: cuando se sabe toda la verdad, la otra opción es mejor para el propio fin y ningún compromiso la excluye. ([v0.21](versiones/TEMO_Tratado_v21.md))

## 7. Más vidas

Más conciencia, por sí misma, no hace mejor el universo. Más vidas lo hacen mejor cuando se cumplen tres cosas:
- la cooperación voluntaria mejora la vida de quienes ya existen;
- no empeora la de nadie;
- y las vidas nuevas merecen vivirse.

Para eso no hace falta sumar el bien de unos con el de otros. La media, en cambio, puede condenarlo.

La vía tiene un límite. Cuando más gente deja menos para cada uno, deja de aprobar que se crezca. Desde ahí sólo la suma pide más vidas, hasta la conclusión de Parfit. Añadir a alguien que no cambia la vida de nadie no es mejor ni peor, y esa neutralidad no puede ser igualdad sin contradecirse. ([v0.19](versiones/TEMO_Tratado_v19.md))

## 8. Lo mejor y lo debido

**¿Obliga lo mejor?** No sin otra premisa. Lo mejor de verdad puede no saberse. Con diez mineros atrapados en uno de dos pozos, lo debido es un acto que se sabe que no es el mejor. Tres reglas para decidir si hay que ayudar dan resultados distintos:
- **No desperdiciar** siempre puede cumplirse y obliga a ayudar cuando no cuesta nada. Pero no obliga a sacar a un niño de un estanque si mojarse cuesta algo.
- **Hacer lo que más suma** obliga también a lanzarse sobre una granada para salvar a otros, y no deja nada por encima del deber.
- **Una regla de clases** obliga en el estanque y no en la granada, a costa de un salto.

Ante la decisión de ayudar, las tres son la misma regla con más o menos clases. ([v0.22](versiones/TEMO_Tratado_v22.md))

**¿Qué va primero?** Si lo que se debe es coherente al quitar y al añadir opciones, de él sale un único «mejor», y ese «mejor» devuelve el mismo deber. Los dos se definen el uno por el otro, y la lógica no dice cuál va primero. ([v0.23](versiones/TEMO_Tratado_v23.md))

**¿Obliga la confianza?** Por sí sola, no basta para exigir nada si no se ve lo que gana quien recibe. Puede fundar un deber callado de cuidar de quien confió, y la aceptación lo vuelve exigible. Quien con su acto lleva a otro a depender de él debe cumplir o avisar a tiempo. ([v0.24](versiones/TEMO_Tratado_v24.md))

**¿Es un principio aceptar que hay deberes?** Aceptar que hay algún deber sólo descarta el nihilismo y no resuelve ningún caso. Lo que uno sólo acepta ante sí mismo puede soltarlo. Atan los deberes aceptados ante otro, que sólo el otro puede soltar, y los que no suelta nadie. Aceptar las normas de la TEMO es deliberar con ellas como premisas, y eso no las hace verdaderas. ([v0.25](versiones/TEMO_Tratado_v25.md))

**¿Chocan la libertad propia (N3) y «no desperdiciar»?** Con preferencias individuales racionales pero entrometidas, sí: exigir a la vez esferas personales protegidas y no desperdiciar (Pareto) forma ciclos y no deja ninguna opción sin superar (Sen). El choque exige entrometimiento mutuo: basta que una sola persona sea tolerante para que ambos principios coincidan sin ciclos. Leer N3 como juego de decisiones libres elimina el ciclo con preferencias separables, pero el equilibrio desperdicia; un pacto voluntario (N4) recupera «no desperdiciar» sin imponer nada, aunque es inestable si puede romperse sin vínculo ni confianza. Y si las preferencias se invierten según lo que haga el otro (Gibbard), las esferas privadas chocan incluso sin invocar «no desperdiciar»: no hay equilibrio puro ni pacto que mejore a ambos. ([v0.35](versiones/TEMO_Tratado_v35.md))

**El amor como propuesta de valor y motivación.** La TEMO adopta el amor universal práctico —orientar voluntariamente la acción hacia el cuidado de toda conciencia— como propuesta explícita, fuera del núcleo lógico y subordinada a los límites de justicia (N3–N4). El cuidado mutuo estabiliza sin fuerza el pacto óptimo de la v0.35 y mueve a ayudar con coste propio más allá del deber, pero el cuidado unilateral expone a la explotación. El amor selectivo hacia personas concretas puede perjudicar o ignorar a terceros y viola el anonimato; el universal es anónimo, pero empata en choques simétricos. Además, amar a alguien no da autoridad para imponerle «su bien» por la fuerza (paternalismo), y bajo «deber implica poder» sólo puede exigirse el cuidado voluntario, nunca un sentimiento involuntario (Kant). ([v0.36](versiones/TEMO_Tratado_v36.md))

**Decisiones en grupo: unanimidad, mayoría y descentralización.** Cuando un grupo debe elegir una sola regla común sin unanimidad, exigir veto de todos convierte el punto de partida en un privilegio oculto, mientras que la mayoría por pares entra en ciclos donde decide quien fija el orden de votación (Condorcet) y puede perjudicar a minorías. La descentralización supera a la centralización uniforme en asuntos separables, aprovecha el conocimiento local (Hayek) y protege mediante la salida voluntaria (N4). Sin embargo, sin un suelo común mínimo falla en tres casos: efectos sobre terceros sin voto (río contaminado), bienes compartidos donde decidir por separado desperdicia (v0.35), y minorías atrapadas sin salida frente a mayorías locales. La subsidiariedad justa —decidir en local lo separable con un suelo común mínimo para terceros y minorías sin salida— supera estrictamente a ambos extremos, pero pierde esa ventaja si el suelo común se corrompe. ([v0.37](versiones/TEMO_Tratado_v37.md))

**Daño, reparación, previsibilidad y responsabilidad.** El coste de reparación a precio de mercado da una base objetiva en bienes materiales sustituibles, pero se queda corto si ignora el **daño moral** —cuya reparación exige reconocimiento además de compensación económica—, si tasa daños corporales según ingresos de mercado (contra N2) o si fija un precio finito para la muerte (que bastantes daños leves superan, v0.15). Bajo «deber implica poder» (v0.34), la muerte irreparable no impone el deber imposible de devolver la vida, pero sí permite exigir mitigación y reconocimiento. Además, ninguna vara única satisface a la vez el principio de control y el daño efectivo (paradoja de la suerte moral, Nagel y Williams); separar **culpa** (modulada por control y previsibilidad) y **deber de reparar** (atado al daño real) disuelve el choque. Por último, la estructura causal distingue usar un daño como medio (vetado por N3) de causarlo como efecto colateral previsto —que sigue exigiendo ausencia de alternativa, proporcionalidad y reparación—, y la responsabilidad por abuso previsible cierra la cadena causal de la v0.20 sin absolver nunca al tercero libre que abusa (Hart y Honoré). ([v0.38](versiones/TEMO_Tratado_v38.md))

**Reparación social, accidentes sin culpa y riesgo compartido.** En un accidente imprevisible no hay culpable, pero sí un daño real: si el daño supera el doble del umbral soportable, ningún reparto bilateral entre los dos inocentes evita arruinar al menos a uno, mientras que un fondo compartido entre participantes de la actividad común repara el daño sin arruinar ni empeorar a nadie (Calabresi, Ripstein). Esa carga social no puede imponerse a terceros ajenos sin actividad compartida ni acuerdo previo (N3–N4), ni equivale a culpa colectiva (Smiley); en infortunios totalmente ajenos a toda actividad y pacto, la solidaridad pertenece al plano de las propuestas (N1 y v0.36). Además, un fondo ciego que cubra también imprudencias evitables convierte la imprudencia en estrategia dominante y empeora a todos, mientras que filtrarlo por previsibilidad —cubrir sólo la mala suerte bruta (Dworkin)— devuelve la prudencia como único equilibrio. Por último, cuando un culpable carece de medios para pagar, un fondo de respaldo con derecho de recobro repara de inmediato a la víctima sin perdonar la deuda ni exigir hoy lo imposible, aunque ningún pago social sustituye el reconocimiento personal del daño moral (Coleman, v0.38). ([v0.39](versiones/TEMO_Tratado_v39.md))

**Control del árbitro, contrapesos y reciprocidad de la responsabilidad.** Tanto la subsidiariedad (v0.37) como la gestión de fondos y juicios de previsibilidad (v0.38–v0.39) dependen de impedir que quien arbitra abuse. En cualquier organización finita, una vigilancia puramente jerárquica de arriba abajo deja siempre una cima sin vigilante; vigilar a todos sin que nadie se juzgue a sí mismo exige un ciclo recíproco con al menos dos instancias. Si el árbitro juzga sus propios abusos o queda exento de la regla que aplica a los ciudadanos (Locke, Rundle), abusar le conviene estrictamente y se rompe la reciprocidad. Repartir el poder entre órganos que se vigilan mutuamente (Montesquieu) frena el abuso unilateral, pero permite la colusión si hay opacidad o falta capacidad de revocación; sólo cerrar el circuito con transparencia y revocación o salida ciudadana (Madison) deja la honestidad como único equilibrio y devuelve su superioridad a la subsidiariedad. Con todo, el control tiene un límite práctico: una capa proporcional mejora frente a la corrupción, pero apilar burocracia sin tope acaba costando más que el abuso evitado. ([v0.40](versiones/TEMO_Tratado_v40.md))

**Vínculos cercanos frente a imparcialidad.** Cuidar primero de un ser querido no contradice el anonimato: la regla relacional «cada cual cuida especialmente de los suyos» es completamente anónima bajo cualquier cambio de nombres (imparcialidad de segundo nivel, Barry y Hooker), a diferencia del privilegio por nombre propio. La frontera práctica separa la **esfera privada** (donde favorecer a un cercano con tiempo y recursos propios sin dañar a terceros es legítimo) del **cargo común** (donde favorecer a un allegado sobre alguien con más mérito es nepotismo y exige recusación, en línea con la v0.40). Incluso en la esfera privada rige el muro negativo absoluto de N3: ningún vínculo autoriza a dañar a un tercero inocente; en la ayuda positiva frente a urgencias extremas ajenas (objeción distributiva de Scheffler), conciliar vínculos y urgencia requiere elegir un umbral como propuesta explícita (igual que en la v0.22). Por último, los deberes especiales legítimos nacen de la aceptación libre o de la dependencia creada (v0.24–v0.25), nunca de etiquetas grupales impuestas ni de complicidades dañinas. ([v0.41](versiones/TEMO_Tratado_v41.md))

**Prueba conjunta unificada y mapa formal de las tres zonas.** Los siete pilares construidos de la v0.33 a la v0.41 (núcleo lógico no vacío, cooperación libre y amor bajo justicia, subsidiariedad sana, culpa separada de reparación, fondo filtrado con respaldo, control recíproco sin colusión y vínculos bajo separación de esferas) se comprueban juntos en un único modelo (`sociedadBase`), sin contradicciones ocultas ni sumas interpersonales coercitivas (Tarski, Hodges). Ningún pilar es redundante: en una prueba de estrés sobre `128` combinaciones (`2⁷`), retirar cualquiera de los siete rompe un teorema concreto de su versión y sólo la configuración completa los supera todos. A la vez, la consistencia no cierra una receta rígida única: existen múltiples sociedades válidas (`sociedadBase`, `sociedadAlternativa`) que cumplen todos los invariantes objetivos (incluidas transparencia y revocación ciudadana), difieren legítimamente en la zona de solapamiento (pluralismo razonable, Rawls) y admiten elecciones privadas opuestas sin daño dentro de una misma sociedad (zona subjetiva). ([v0.42](versiones/TEMO_Tratado_v42.md))

## 9. La intuición como indicio

Una intuición sólo es indicio de una verdad si es más frecuente donde esa verdad se cumple. Si sale sólo de un origen evolutivo y cultural que no sigue a la verdad, no es indicio, por muchos que coincidan. Hay tres salidas:
- que el origen siga a la verdad;
- que la intuición responda a la verdad además de a su origen;
- o que coincidan fuentes independientes.

Ninguna se comprueba sólo con intuiciones. ([v0.26](versiones/TEMO_Tratado_v26.md))

## 10. Dios, la verdad y el bien

**Afirmar o negar a Dios.** Las dos cosas pueden afirmarse sin contradicción.
- El mal no contradice a un Dios bueno si Dios no puede hacer que criaturas libres elijan siempre el bien.
- Saber todo no exige reunir todas las verdades en un conjunto.
- Pensar a Dios no decide: un ser que no puede faltar existe si es posible y falta si es posible que falte, y las dos cosas pueden pensarse.

**Verdad y bien.** Negar que haya alguna verdad se refuta a sí mismo. Negar todo bien sólo se refuta si conocer la verdad se tiene por un bien. ([v0.27](versiones/TEMO_Tratado_v27.md))

**Deducir.** Deducir no da información nueva sobre el mundo, pero sí saber nuevo sobre lo que se sigue. Las primeras premisas no se deducen. No poder negar a Dios no prueba que exista: la reducción al absurdo que lo intenta necesita que toda verdad pueda demostrarse. Del bien objetivo sólo sale una moral objetiva si hay un puente entre el bien y el deber que también sea objetivo. En la TEMO, ese puente son N1 a N5. ([v0.28](versiones/TEMO_Tratado_v28.md))

**La verdad como bien.** Con los axiomas «la verdad existe de forma objetiva» y «la verdad objetiva es mejor», conocer la verdad es mejor que ignorarla para cualquiera. Eso no da derecho a imponerla.

**Dios como explicación.** Que haya un bien y un mal objetivos encaja mejor con Dios que con una teoría sin valores, pero no mejor que con un realismo sin Dios. Ninguna hipótesis encaja mejor que otra con todo lo que podría pasar. ([v0.29](versiones/TEMO_Tratado_v29.md))

**Bueno y mejor.** Que lo bueno sea mejor que lo que no lo es no hace bueno lo mejor. Un mal menor es mejor sin ser bueno, y no garantiza un bien supremo. ([v0.30](versiones/TEMO_Tratado_v30.md))

**Lo mejor y lo bueno.** «Lo mejor es bueno», leído como «todo lo que es mejor que algo es bueno», hace buena la verdad, pero borra el mal menor. «Bueno es mejor que malo» deja sitio al mal menor y a lo neutro, y con un punto neutro se sigue de las definiciones, pero no hace buena la verdad. Si lo mejor en términos absolutos es aquello frente a lo cual todo lo conocido comparable es malo o peor, siempre hay algo así entre opciones finitas sin empates. Pero entonces «lo mejor es bueno» sólo añade algo donde no se conoce nada bueno comparable, y ahí hace bueno lo malo. ([v0.31](versiones/TEMO_Tratado_v31.md))

**Lo mejor en términos objetivos.** Si lo mejor en términos objetivos es el mejor bien conocido, es bueno por definición y ningún mal pasa por bueno, pero puede faltar entre bienes que empatan o que no se pueden comparar. Lo mejor conocido, lo que nada de lo conocido supera, puede ser el menos malo, y deja de serlo en cuanto se conoce algo mejor. Con «bueno es mejor», si se conoce algún bien y los bienes se pueden ordenar, los dos coinciden. Lo mejor es objetivo si el juicio es igual para todos, aunque cada uno conozca cosas distintas. ([v0.32](versiones/TEMO_Tratado_v32.md))

La TEMO no afirma ni niega a Dios.

## 11. Lo que queda abierto

- Elegir entre el salto, la dependencia del menú y la agregación para comparar daños.
- Justificar el paso de las razones propias a las ajenas, que cada argumento conocido hace con una premisa más.
- El valor de quien no puede cooperar y de los seres posibles.
- Un criterio de prudencia para actuar sin saber, y dónde poner los límites de clase del deber.
- Una vía hacia la verdad moral distinta de la intuición.
- Lo creíble que sea de entrada cada hipótesis sobre Dios, cómo leer «bueno» y qué axioma lo une con «mejor».
- Qué cuenta como conocido al hablar de lo mejor, y cómo elegir entre varias cosas que nada supera.
- Si una moral objetiva adopta la realizabilidad conjunta frente a los dilemas, cómo justificar la premisa puente de no forzar a quien no debe y cómo tratar los empates simétricos cuando abstenerse tiene coste.
- El límite de subsistencia y segunda oportunidad al recobrar deudas futuras de un culpable; cómo valorar la proporcionalidad de un daño colateral sin una escala única; cómo trazar en la práctica los casos dudosos entre imprevisible e imprudente; y cómo trazar la frontera práctica entre asunto local y efecto sobre terceros.

## 12. Cómo leer el detalle

Cada versión, en [`versiones/`](versiones/README.md), tiene cuatro piezas:
- un **tratado**, con la pregunta, los modelos, los resultados y sus fuentes;
- una **auditoría**, con las premisas de cada resultado y lo que pasa al retirarlas;
- unas **pruebas** en Python;
- y un **registro** de lo ejecutado.

Los módulos de Lean están en [`lean/`](lean/TEMO.lean). El [README](README.md) recoge las fuentes principales.
