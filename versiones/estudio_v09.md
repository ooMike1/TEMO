# Estudio v0.9 · El paso a los demás

¿Puede la razón que cada cual tiene ante su propio sufrimiento llegar, sin premisas nuevas, al sufrimiento de los demás? **No. Cada argumento examinado da el paso añadiendo una premisa, y cada premisa llega a un sitio distinto.** La identidad personal sólo alcanza a los demás si se cuida por igual de alguna etapa propia sin conexión psicológica directa. Fundar la razón en el sufrimiento alcanza a cualquiera que sufra, pero esa premisa es la imparcialidad misma. La interpelación y la exigencia piden menos, pero dejan fuera a quien sufre sin dirigirse a nadie ni exigir nada. [Demostraciones en Lean](../lean/Estudio_v09.lean)

La [v0.8](estudio_v08.md) se conserva íntegra. Esta versión hace dos cosas. Examina cuatro argumentos de la bibliografía que intentan dar el paso a los demás. Y reúne en una sola lista todos los supuestos de los que dependen los resultados del estudio, de la v0.4 a la v0.9.

## 1. El problema

La [v0.6](estudio_v06.md) dejó abierta una pregunta decisiva: si el carácter adverso de una vivencia da razones a otros sin introducir N1 y N2 como premisas. La [v0.7](estudio_v07.md) probó que la invariancia no basta. El egoísmo trata igual los casos iguales y sólo da a cada cual razones respecto de sí. La v0.8 probó que la prudencia necesita un paso del mismo tipo para ir del presente al futuro. El egoísta coherente puede dar los dos pasos, ninguno o defender que las personas y los momentos difieren en algo que importa. [Límite del interés propio](../lean/Estudio_v07/Simetria.lean) · [Paridad](../lean/Estudio_v08/Paridad.lean)

Cada argumento se examina del mismo modo. Primero se identifica la premisa que añade. Después Lean caracteriza qué se sigue en todos los regímenes que la aceptan. Por último, un modelo cumple la premisa y no da el paso allí donde ésta no llega. El punto de partida es común: cada agente tiene alguna razón para aliviar su propio sufrimiento. Un animal o un bebé pueden sufrir sin ser agentes. La pregunta es qué sufrimientos dan razones a quién.

## 2. La identidad personal

Derek Parfit sostuvo que la identidad personal consiste en continuidad física y psicológica, sin ningún hecho adicional. Según él, lo que importa no es la identidad sino la relación R. Ésta combina la conexión psicológica y la continuidad. La conexión está formada por vínculos directos, como recordar una experiencia o llevar a cabo una intención anterior. La continuidad consiste en cadenas de conexiones fuertes que se solapan. La conexión admite grados. Si la frontera entre mi vida y las demás es menos profunda de lo que parece, quizá el paso a los demás sea menos difícil.

**Modelo.** Una etapa es una persona en un momento. Una relación mide cuánto une cada etapa con cada otra. Se ensayan dos premisas. *Sólo importa la relación*: si una etapa tiene razón respecto de otra, la tiene respecto de toda etapa que le importe al menos tanto. *Prudencia plena*: cada etapa tiene razón respecto de todas las de su propia vida.

**Resultado.** Lean prueba que x tiene razón respecto de z en todos los regímenes con ambas premisas exactamente cuando z le importa al menos tanto como alguna etapa propia. Prueba también que el egoísmo a lo largo de la vida cumple la primera premisa exactamente cuando la frontera entre personas es un salto: para cada etapa, toda etapa ajena importa menos que cualquier etapa propia. [La ruta de la identidad](../lean/Estudio_v09/Identidad.lean)

**Ana y Bruno.** Ana hoy guarda conexión directa con Ana mañana, y ésta con Ana de anciana. Ana de anciana ya no guarda conexión directa con Ana hoy. Bruno no guarda ninguna con Ana. Si sólo importa la conexión y Ana cuida por igual de toda su vida, Ana hoy tiene razón respecto de Bruno: le importa tanto como su propia vejez, de la que sí cuida. El egoísta tiene dos salidas coherentes. La primera mide lo que importa con una relación que une todas las etapas de Ana y a nadie más. La continuidad es una de ellas, porque las cadenas de conexiones unen a Ana hoy con Ana de anciana y no con Bruno. La frontera vuelve a ser un salto. La respuesta de Christine Korsgaard a Parfit ofrece otra relación de este tipo, la unidad de agencia. Para ella, la persona es una unidad práctica porque tiene que actuar con un solo cuerpo y vive según planes. La segunda salida renuncia a la prudencia plena y cuida sólo de las etapas conectadas. Entonces Ana de anciana queda fuera junto con Bruno. La concepción de Parfit admite esta salida: si la conexión se debilita, también puede debilitarse la preocupación por el propio futuro. [Dos salidas](../lean/Estudio_v09/Identidad.lean)

**Alcance.** En los casos ordinarios no hay conexiones psicológicas directas entre personas distintas. Por eso esta ruta sólo llega a un desconocido si se cuida por igual de alguna etapa propia sin conexión directa. Cuando llega, alcanza a cualquiera que sufra, sea o no agente, porque el modelo sólo mide la relación entre etapas y no exige capacidades. Es la única ruta examinada que parte de una premisa que muchos egoístas aceptan, la prudencia plena. Pero exige además que sólo importe la conexión.

Python recorre 3.645 modelos con tres etapas. Las reparte entre personas de las cinco formas posibles y da a la relación entre etapas distintas todos los grados de 0 a 2. Lo que se sigue en todos los regímenes coincide siempre con la caracterización. La ruta alcanza a otra persona en 2.744 modelos. En los 901 restantes, 729 de ellos con una sola persona, el egoísmo es coherente, y esto ocurre exactamente cuando la frontera es un salto. [Enumeración independiente](pruebas_v09.py)

## 3. Lo que funda la razón

**Publicidad normativa.** Una razón es neutral respecto del agente si no depende de quién la tiene. La neutralidad es distinta de la universalidad: «cada cual tiene razón para aliviar su propio sufrimiento» es universal y relativa al agente. Llamemos publicidad normativa a la tesis de que la razón que uno tiene respecto del sufrimiento de alguien la tiene cualquiera. Lean prueba que equivale a la neutralidad: la razón depende sólo de quien sufre. Con el punto de partida, cualquiera tiene entonces razón respecto del sufrimiento de cualquier agente. El resultado es definicional. La publicidad normativa no es un argumento para dar el paso: es el paso. [Publicidad normativa](../lean/Estudio_v09/Publicidad.lean)

**El fundamento.** Thomas Nagel sostuvo en *The View from Nowhere* que el dolor, visto desde un punto de vista objetivo, no es malo sólo para quien lo sufre: su maldad da a cualquiera una razón para que cese. Un argumento de consistencia anterior pasa de la humanidad propia a la ajena: si mi humanidad hace de mis deseos razones, la tuya hace lo mismo con los tuyos. Korsgaard encuentra versiones de él en *The Possibility of Altruism*, del propio Nagel, y en Gewirth. Los dos argumentos comparten una estructura. Mi razón ante mi sufrimiento se apoya en un rasgo de quien sufre y no en que el sufrimiento sea mío. En el modelo, la razón se funda en un rasgo de quien sufre: los casos con el mismo rasgo valen igual, sea quien sea el que tiene la razón. Lean prueba que la razón respecto de alguien se sigue en todos los regímenes así fundados exactamente cuando algún agente comparte con él el rasgo. [Alcance del fundamento](../lean/Estudio_v09/Publicidad.lean)

La estructura es la misma y el alcance depende del rasgo. Si el rasgo es sufrir, la razón alcanza a todo ser que sufra. Si es la humanidad, entendida como capacidad de elegir por razones, alcanza sólo a quien la tiene y deja fuera a quien sólo siente. Para el estudio, que quiere contar a seres que sienten sin ser agentes, la diferencia entre los rasgos es decisiva.

**Lo que falta.** La v0.7 mostró que el egoísmo es universal y anónimo. Su fundamento incluye que el sufrimiento sea mío. Quien defienda esta ruta tiene que mostrar que el fundamento lo excluye. Korsgaard lo vio con claridad. La consistencia sólo obliga a reconocer que tu humanidad es normativa para ti, como la mía lo es para mí. No obliga a compartir tus razones, y el egoísta puede tratarlas como propiedad privada. Es la objeción que la v0.7 formalizó. Nagel apela a cómo aparece el dolor desde un punto de vista objetivo. Es una razón a favor de la premisa, no una derivación desde premisas más débiles.

## 4. La interpelación

Korsgaard concluyó que hacía falta algo más que la consistencia y lo buscó en el carácter público de las razones, por analogía con el argumento de Wittgenstein contra el lenguaje privado. Según ella, el espacio de la conciencia lingüística es público. Es imposible oír como mero ruido las palabras de una lengua que se conoce, y quien me llama por mi nombre me da una razón para detenerme. En el modelo, si alguien dirige a otro la razón que le da su sufrimiento y éste la entiende, el segundo tiene esa razón. Lean prueba que c tiene razón respecto del sufrimiento de b en todos los regímenes exactamente en dos casos: b es el propio c y c es agente, o bien b se dirige a c y c le entiende. [Alcance de la interpelación](../lean/Estudio_v09/Publicidad.lean)

**Límites.** La ruta sólo alcanza a quien se dirige a otro y es entendido. Korsgaard cuenta entre las interpelaciones el grito de un animal. No es mero ruido: expresa dolor y significa que hay una razón para cambiar su situación. Así responde a la objeción de que una ética fundada en el valor de la humanidad deja sin estatuto moral a los animales. Con ese dato, la ruta alcanza al animal que grita y es entendido. Sigue dejando fuera a quien sufre sin que nadie lo oiga o lo entienda. Además, entender una queja puede obligar a considerarla, pero tener una razón que favorece actuar es más. La v0.6 ya contenía un agente que conoce la queja y su motivo y prefiere con coherencia la ganancia. La analogía muestra que las razones no son esencialmente privadas. Que entender una queja dé ya una razón es la premisa que la ruta añade. [Conocer la queja y preferir la ganancia](../lean/Estudio_v06/Razon.lean)

## 5. La exigencia

Stephen Darwall sostuvo que las obligaciones morales tienen carácter de segunda persona. Consisten en exigencias que unas personas pueden dirigirse a otras y en la responsabilidad de responder ante ellas. Quien dirige una exigencia presupone que el destinatario puede guiarse libremente por razones. Presupone además una autoridad que comparten todos los agentes competentes. Darwall toma esta idea de la exhortación (*Aufforderung*) de Fichte. En el modelo, exigir a alguien una pretensión de cierta clase presupone la autoridad de todo agente competente para exigir esa misma clase a quien exige. Lean prueba que a queda obligado ante c en una clase de pretensiones, en todos los regímenes, exactamente cuando a exige esa clase a alguien y c es competente. [Alcance de la exigencia](../lean/Estudio_v09/Exigencia.lean)

**Ana, Bruno, Carla y un animal.** Ana exige a Bruno que se abstenga de dañarla. Queda obligada a abstenerse también ante Carla, a quien no exigió nada. La premisa no la obliga ante el animal ni a auxiliar a nadie, porque sólo exigió abstención. Tampoco obliga a Carla, que no exige nada. [Límites de la exigencia](../lean/Estudio_v09/Exigencia.lean)

**Lectura.** La ruta da reciprocidad entre agentes en las clases de pretensión que cada uno exige. Encaja mejor con la justicia, que limita los medios (N3 a N5), que con la consideración del sufrimiento (N1 y N2). Darwall cuenta también como exigencias implícitas actitudes como el resentimiento, de modo que casi todo agente exige algo. La ruta responde además a un punto que la v0.7 dejó abierto. Quien sólo describe una tabla de veredictos no se atribuye ningún derecho, y faltaba mostrar que quien argumenta queda comprometido. La ruta sitúa el compromiso en exigir, no en argumentar. [Negación sin contradicción en v0.7](../lean/Estudio_v07/Fundamentos.lean)

## 6. Balance de las rutas

| Ruta | Premisa que añade | A quién alcanza | Cómo se rechaza sin incoherencia |
|---|---|---|---|
| Identidad (Parfit) | Sólo importa la conexión y la prudencia es plena | A quien importe tanto como la etapa propia menos conectada; si ésta carece de conexión directa, a cualquiera que sufra | Medir lo que importa con la continuidad o con la unidad de agencia, o renunciar a la prudencia plena |
| Fundamento en el sufrimiento (Nagel, 1986) | La razón se funda en el sufrimiento, no en que sea mío | A cualquiera que sufra | Incluir en el fundamento que el sufrimiento sea mío |
| Fundamento en la humanidad (argumento de consistencia) | La razón se funda en la capacidad de elegir por razones | A quien elige por razones | Igual que la anterior; Korsgaard acepta esta objeción |
| Interpelación (Korsgaard) | Entender una queja dirigida da la razón | A quien se dirige a otro y es entendido; para Korsgaard, también al animal que grita | Distinguir considerar una queja de tener una razón |
| Exigencia (Darwall) | Exigir presupone la autoridad de todo agente competente | A los agentes competentes, en la clase exigida, si se exige algo | No exigir nada |

**Resultado conjunto.** En una escena con Ana, Bruno, Carla y un animal, Bruno pide ayuda a Ana y el animal sufre sin que nadie lo oiga. Lean construye un régimen que cumple a la vez el fundamento en la humanidad, la interpelación y la exigencia sin dar ninguna razón ni ningún deber respecto del animal. [El animal queda fuera](../lean/Estudio_v09/Rutas.lean) Python calcula a quién alcanza Ana por cada ruta. El fundamento en el sufrimiento alcanza a los cuatro. El de la humanidad y la exigencia, a los tres humanos. La interpelación, sólo a la propia Ana y a Bruno. De estas cuatro rutas, sólo el sufrimiento alcanza al animal. Si el animal gritara y Ana lo entendiera, también lo alcanzaría la interpelación, como sostiene Korsgaard. La identidad lo alcanzaría si se cumple su condición. [Enumeración independiente](pruebas_v09.py)

**Conclusión.** Ninguna ruta da el paso desde el solo punto de partida. Todas lo cambian por una premisa, y difieren en lo que piden y en lo lejos que llegan. La identidad pide premisas que muchos aceptan, pero el egoísta conserva dos salidas coherentes. El fundamento en el sufrimiento llega tan lejos como exigen N1 y N2, pero su premisa es N2 en forma precisa. La interpelación y la exigencia piden menos y dejan fuera a quien sufre sin dirigirse a nadie ni exigir nada. Para el estudio, N2 sigue siendo una premisa. Lo que cambia es su mapa: qué argumentos la apoyan, hasta dónde llega cada uno y dónde puede rechazarse sin incoherencia. La objetividad que reclama el título depende de esa premisa, y el estudio lo dice así.

## 7. Registro de supuestos

Esta sección reúne en una sola lista los supuestos de los que dependen los resultados del estudio, de la v0.4 a la v0.9. La clase distingue premisas normativas, hipótesis alternativas, criterios de decisión, supuestos descriptivos, definiciones y elecciones de representación. La última columna dice qué ocurre al retirar o variar el supuesto y enlaza el resultado que lo muestra. Un guion indica que no hay resultado formal.

### Núcleo normativo

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| N1. Consideración experiencial: el sufrimiento cuenta prima facie a favor de aliviarlo | Premisa normativa propuesta | [v0.4](estudio_v04.md) | La misma adversidad admite interpretaciones con y sin razón para evitarla. [`adversity_not_sufficient_in_bare_model`](../lean/Estudio_v05.lean) |
| N2. Imparcialidad de fundamento: la identidad de quien sufre no altera el peso de una adversidad equivalente | Premisa normativa propuesta | [v0.4](estudio_v04.md) | El egoísmo cumple la invariancia y sólo da a cada cual razones respecto de sí. [`limite_del_interes_propio`](../lean/Estudio_v07/Simetria.lean). Las secciones 2 a 5 ensayan premisas que la sustituyan |
| N3. No sometimiento arbitrario: sustituir la dirección de otra vida exige un fundamento independiente | Premisa normativa propuesta | [v0.4](estudio_v04.md) | La opción con menos cargas en total impone una carga nueva a quien la rechaza. [`necesidad_y_veto`](../lean/Estudio_v06/Justicia.lean) |
| N4. Consentimiento válido y compatible con los derechos de terceros | Premisa normativa propuesta | [v0.4](estudio_v04.md) | Dos pueden coordinarse en un equilibrio que ninguno quiere abandonar y que un tercero veta. [`equilibrio_con_veto`](../lean/Estudio_v06/Juegos.lean) |
| N5. Defensa limitada | Premisa normativa provisional | [v0.4](estudio_v04.md) | La prohibición absoluta y la excepción defensiva cumplen la igualdad y discrepan. [`igualdad_no_decide_la_excepcion`](../lean/Estudio_v07/Derecho.lean) |

### Justicia y límites de los medios

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| No agresión: invadir o bloquear sin consentimiento exige un título independiente | Concreción de N3 | [v0.6](../lean/Estudio_v06/Justicia.lean) | Añadir como excepción la mejora certificada sólo lo respeta si cada injerencia certificada ya tiene título. [`PNA.alcance_de_la_excepcion`](../lean/Estudio_v07/NoAgresion.lean) |
| P1 a P14 sobre la excepción consecuencialista y la autonomía racional finita | Tesis examinadas, no adoptadas | [v0.7](estudio_v07.md#el-principio-de-no-agresión-y-la-autonomía-racional-finita) | Una ganancia agregada verificable es compatible con una pérdida cierta para quien la rechaza. [`PNA.mejora_certificable_con_perdedor`](../lean/Estudio_v07/NoAgresion.lean) |
| Consentimiento presunto: título para socorrer ante una urgencia, con cuatro condiciones | Premisa normativa propuesta | [v0.8](../lean/Estudio_v08/Urgencia.lean) | Sin él, todo régimen compatible con la no agresión prohíbe sacar del agua a una víctima inconsciente. [`pna_sin_titulo_prohibe_el_rescate`](../lean/Estudio_v08/Urgencia.lean) |
| Sancionar o coaccionar exige un título | Premisa normativa | [v0.6](../lean/Estudio_v06/Justicia.lean) | El título no basta: con él, sancionar y no sancionar siguen siendo compatibles. [`titulo_no_decide_sancion`](../lean/Estudio_v06/Justicia.lean) |
| Derecho a la vida: está prohibido privar de la vida a un titular | Premisa normativa | [v0.7](../lean/Estudio_v07/Derecho.lean) | Vivir, querer vivir y argumentar no fijan quién es titular. [`vivir_y_argumentar_no_fijan_el_derecho`](../lean/Estudio_v07/Derecho.lean) |
| Principio puente: la negativa de quien decide conserva autoridad mientras el otro carezca de título | Propuesta pendiente de justificación | [v0.7](estudio_v07.md) | La simetría admite que decida quien asumiría el compromiso o quien lo solicita. [`PNA.atribuciones_simetricas`](../lean/Estudio_v07/NoAgresion.lean) |
| Reserva: desplazar la decisión de otro sobre divulgar lo suyo exige consentimiento o título | Hipótesis normativa | [v0.7](../lean/Estudio_v07/Derecho.lean) | El origen causal y el valor estimado no distinguen la lectura privada de la difusión autorizada. [`origen_causal_y_valor_no_identifican_permiso`](../lean/Estudio_v07/Derecho.lean) |
| Lealtad al encargo: no adelantar una decisión ajena pendiente sin ampliación ni título | Premisa normativa | [v0.7](../lean/Estudio_v07/Derecho.lean) | El tercero sólo conoce la nota mediante un reenvío cuyo plan se ocultó. [`reenvio_que_depende_de_ocultar_el_plan`](../lean/Estudio_v07/Derecho.lean) |
| Consultar antes de divulgar si hay una duda pertinente | Regla de cuidado propuesta | [v0.7](../lean/Estudio_v07/Derecho.lean) | Quien mantiene el proyecto de enviar sólo puede hacerlo con seguridad si consulta; sin consulta, sólo es seguro renunciar. [`consultar_o_renunciar_al_envio`](../lean/Estudio_v07/Derecho.lean) |

### Ayuda, reparación y bien

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Solidaridad: una necesidad grave da a otros una razón para ayudar | Principio candidato | [v0.6](../lean/Estudio_v06/Justicia.lean) | Sin la extensión solidaria, el respeto queda exigido y ningún auxilio. [`respeto_reciproco_y_auxilio`](../lean/Estudio_v07/Simetria.lean) |
| Deber de aviso: avisar si el daño es grave, nadie más lo cubre y el aviso es posible, legítimo, asequible y compatible con otros deberes | Hipótesis normativa | [v0.7](../lean/Estudio_v07/Auxilio.lean) | Las mismas razones solidarias admiten el deber y su ausencia. [`razon_no_fija_deber`](../lean/Estudio_v06/Justicia.lean) |
| Auxilio restaurador tras una agresión | Propuesta | [v0.6](../lean/Estudio_v06/Justicia.lean) | La no agresión sola no excluye omitir el aviso. El principio lo excluye tras una agresión conocida, no tras un accidente. [`auxilio_en_el_pozo`](../lean/Estudio_v06/Justicia.lean) |
| Reparación: repara el responsable y, por extensión, quien puede hacerlo | Premisas normativas | [v0.7](../lean/Estudio_v07/Auxilio.lean) | Sin la extensión, sólo debe el responsable. [`alcance_del_deber_reparador`](../lean/Estudio_v07/Auxilio.lean) |
| Prevención: quien crea un riesgo debe neutralizarlo | Hipótesis normativa | [v0.7](../lean/Estudio_v07/Auxilio.lean) | Excluye omitir y, si el aviso no es eficaz, también avisar. No impone otro medio. [`alcance_de_la_prevencion`](../lean/Estudio_v07/Auxilio.lean) |
| Restituir a la víctima es mejor | Premisa local de valor | [v0.7](../lean/Estudio_v07/Auxilio.lean) | Con los mismos hechos y permisos, dos valoraciones ordenan al revés devolver y conservar. [`reparacion_sin_premisa_de_valor`](../lean/Estudio_v07/Auxilio.lean) |
| La sintiencia de la víctima, y no su especie biológica, basta para el deber de aviso | Premisa normativa propuesta | [v0.7](../lean/Estudio_v07/Auxilio.lean) | Con la especie, el deber ante la víctima de otra especie queda abierto. [`alcance_de_la_solidaridad_entre_especies`](../lean/Estudio_v07/Auxilio.lean) |
| Gratitud al benefactor y correspondencia a otros | Premisas normativas | [v0.7](../lean/Estudio_v07/Simetria.lean) | Sin la extensión, sólo hay razón para corresponder al benefactor. [`alcance_de_corresponder_a_desconocidos`](../lean/Estudio_v07/Simetria.lean) |
| Perdonar o no es decisión de la víctima | Premisa normativa | [v0.7](../lean/Estudio_v07/Auxilio.lean) | La misma regla de aviso admite un régimen que permite reservar el perdón y otro que no. [`deber_de_aviso_no_fija_deber_de_perdonar`](../lean/Estudio_v07/Auxilio.lean) |
| Un pacto válido da pretensión a la contraprestación | Premisa normativa | [v0.6](../lean/Estudio_v06/Acuerdos.lean) | Honrar las promesas no decide si un regalo da pretensión. [`honrar_promesas_no_resuelve_el_don`](../lean/Estudio_v07/Derecho.lean) |
| Autoridad moral: la integridad acreditada da razón para atender un juicio, sin potestad | Principio candidato | [v0.6](../lean/Estudio_v06/AutoridadMoral.lean) | Sin el dato decisivo, el juicio de la fuente íntegra no distingue entre casos. [`integridad_sin_ventaja_informativa`](../lean/Estudio_v06/AutoridadMoral.lean) |

### Decidir con información incompleta

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Coherencia práctica: no elegir una opción si otra factible se juzga mejor | Requisito de racionalidad | [v0.5](../lean/Estudio_v05.lean) | Excluye una mala elección exactamente cuando cada opción mala tiene un rival factible juzgado mejor. [`cobertura_exacta`](../lean/Estudio_v06/Razon.lean) |
| Prioridad: la opción que retira una queja justificada se juzga mejor | Premisa examinada | [v0.6](../lean/Estudio_v06/Razon.lean) | Quien conoce la queja puede preferir con coherencia la ganancia. [`informado_prefiere_ganancia`](../lean/Estudio_v06/Razon.lean) |
| Capacidad de preferir un coste propio por el bien de otro | Propuesta sobre la racionalidad plena | [v0.6](../lean/Estudio_v06/Razon.lean) | Se elige con coherencia sin esa capacidad. [`coherencia_sin_capacidad_de_renuncia`](../lean/Estudio_v06/Razon.lean) |
| Regla prudente: descartar una opción si otra admisible nunca es peor y en algún caso es mejor | Criterio revisable | [v0.6](../lean/Estudio_v06/Prudencia.lean) | Si actuar ya nunca es peor, descarta esperar exactamente cuando actuar es admisible y esperar puede agravar. [`cuando_esperar_solo_puede_empeorar`](../lean/Estudio_v08/MalMenor.lean) |
| Elegir cuando la regla prudente deja varias opciones | Pendiente; se ensayaron minimizar la peor pérdida y ponderar los estados | [v0.6](estudio_v06.md), [v0.7](../lean/Estudio_v07/Aprendizaje.lean) | Esperar y objetar superan la regla, y cada una sale peor que la otra en algún estado. [`esperar_tambien_es_apostar`](../lean/Estudio_v08/MalMenor.lean) |
| Previsión: si lo observado garantiza que esperar agrava, y actuar ya es legítimo y de coste razonable, hay que actuar ya | Premisa normativa | [v0.8](../lean/Estudio_v08/Prevision.lean) | Si quien decide no puede saber que esperar agrava, la premisa no obliga aunque agrave. [`servir_sin_poder_prever`](../lean/Estudio_v08/Prevision.lean) |
| Fiabilidad: quien calla sin aceptar objeta antes del cierre; contenido propuesto a partir de Simmons | Supuesto de conducta y condición propuesta | [v0.8](../lean/Estudio_v08/Silencio.lean) | Saber, tener plazo y tener medios no basta si objetar se castiga. [`informacion_y_medios_no_bastan`](../lean/Estudio_v08/Silencio.lean) |
| Imputar el silencio (H1) o sólo responder del daño (H2) | Hipótesis alternativas | [v0.8](../lean/Estudio_v08/Imaginario.lean) | Bajo H1, perder el derecho depende sólo de la lectura común y de la confianza, no de lo aceptado. [`imputar_no_es_acreditar`](../lean/Estudio_v08/Imaginario.lean) |
| Número: ampliar, sustituir y encadenar para la comparación débil; ampliar, sustituir, añadir y combinar para la estricta | Premisas ensayadas | [v0.8](../lean/Estudio_v08/Numero.lean) | Sin cualquiera de las cuatro estrictas, hay una comparación que no prefiere al grupo mayor. [`cada_premisa_estricta_hace_falta`](../lean/Estudio_v08/Numero.lean) |
| Lo mejor es debido | Pendiente | [v0.8](estudio_v08.md) | Sin ella, el número no establece que salvar al grupo mayor sea obligatorio. — |
| Comparar caso a caso, sin sumar entre estados ni entre personas | Elección de método | [v0.6](../lean/Estudio_v06/Prudencia.lean) | Si el eco se suma al daño directo, la suma impone a los afectados la opción que les perjudica. [`el_eco_disuelve_y_la_suma_impone`](../lean/Estudio_v08/Imaginario.lean) |

### Rutas hacia los demás

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Sólo importa la conexión, con prudencia plena | Premisas ensayadas | [v0.9](../lean/Estudio_v09/Identidad.lean) | Con la continuidad como medida, o sin prudencia plena, el egoísmo es coherente. [`dos_salidas_del_egoista`](../lean/Estudio_v09/Identidad.lean) |
| La razón se funda en un rasgo de quien sufre | Premisa ensayada | [v0.9](../lean/Estudio_v09/Publicidad.lean) | Sin ella, la invariancia sólo da a cada cual la razón ante su propio sufrimiento. [`limite_del_interes_propio`](../lean/Estudio_v07/Simetria.lean) |
| Entender una queja dirigida da la razón | Premisa ensayada | [v0.9](../lean/Estudio_v09/Publicidad.lean) | Sólo alcanza a quien se dirige a otro y es entendido. [`alcance_de_la_interpelacion`](../lean/Estudio_v09/Publicidad.lean) |
| Exigir presupone la autoridad de todo agente competente | Premisa ensayada | [v0.9](../lean/Estudio_v09/Exigencia.lean) | Sólo obliga a quien exige, ante los competentes y en la clase exigida. [`limites_de_la_exigencia`](../lean/Estudio_v09/Exigencia.lean) |

### Supuestos descriptivos, definiciones y representación

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Paciente y agente moral se distinguen: una conciencia puede sufrir sin voluntad reflexiva | Distinción conceptual y supuesto descriptivo | [v0.4](estudio_v04.md) | — |
| Existe un organismo vivo del mundo considerado y sufrir requiere conciencia | Condiciones de significado | [v0.7](estudio_v07.md) | — |
| Autonomía racional finita: las voluntades reales conocen y pueden poco | Supuesto descriptivo | [v0.7](estudio_v07.md#el-principio-de-no-agresión-y-la-autonomía-racional-finita) | — |
| Los datos que cuentan se fijan antes de aplicar la invariancia | Elección de representación | [v0.7](estudio_v07.md) | La invariancia no excluye escoger caprichosamente qué rasgos importan. — |
| Certificar es valer en todos los estados compatibles con lo observado | Definición | [v0.7](../lean/Estudio_v07/NoAgresion.lean) | — |
| Pérdidas en números naturales, comparadas dentro de cada caso | Elección de representación | [v0.6](../lean/Estudio_v06/Prudencia.lean) | — |
| El eco de un acto depende sólo de lo que se ve de él | Elección de representación | [v0.8](../lean/Estudio_v08/Imaginario.lean) | — |
| Tiempo en etapas y horizonte fijo | Elección de representación | [v0.6](../lean/Estudio_v06/Juegos.lean), [v0.7](estudio_v07.md) | — |

## 8. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Ruta de la identidad (v0.9) | Parfit, *Reasons and Persons*, parte III | Parfit sostiene que la identidad no es lo que importa y que la conexión admite grados. La v0.9 muestra que esa tesis sólo llega a un desconocido con prudencia plena hacia etapas propias sin conexión directa. |
| Salida por la unidad de agencia (v0.9) | Korsgaard, «Personal Identity and the Unity of Agency» | Korsgaard funda la unidad práctica de la persona en la agencia. En el modelo, esa unidad hace de la frontera entre personas un salto y deja coherente al egoísta prudente. |
| Fundamento de la razón (v0.9) | Nagel, *The View from Nowhere*; Korsgaard, *The Sources of Normativity* | Nagel funda en el dolor razones neutrales respecto del agente. Korsgaard expone el argumento de consistencia que pasa de la humanidad propia a la ajena y lo rechaza, porque sólo prueba que tu humanidad es normativa para ti. La v0.7 había formalizado esa objeción. |
| Interpelación (v0.9) | Korsgaard, *The Sources of Normativity*, lección 4; Wittgenstein | Korsgaard busca el paso en el carácter público de las razones y lo extiende al grito de un animal. La v0.9 fija su alcance y separa entender una queja de tener una razón. |
| Exigencia (v0.9) | Darwall, *The Second-Person Standpoint*; Fichte | Darwall funda la obligación en la autoridad recíproca de quienes se dirigen exigencias. Da reciprocidad entre agentes y no alcanza a quien no puede exigir. |
| Balance de las rutas (v0.9) | Sidgwick, dualismo de la razón práctica | Sidgwick concluyó que la razón no decide entre el egoísmo racional y la benevolencia universal. La v0.9 confirma que cada ruta para decidir añade una premisa y precisa cuál. |

## 9. Balance

La aportación principal es un mapa del paso a los demás. Cuatro argumentos conocidos lo intentan, y cada uno lo consigue con una premisa y un alcance propios. La identidad personal no da el paso salvo que se cuide por igual de etapas propias sin conexión. El fundamento en el sufrimiento lo da por completo, pero su premisa es la imparcialidad misma. La interpelación y la exigencia piden menos y dejan fuera a quien sufre sin dirigirse a nadie ni exigir nada. El estudio conserva N2 como premisa explícita y sabe ahora qué la apoya y dónde puede rechazarse sin incoherencia. La segunda aportación es el registro: una sola lista con la clase de cada supuesto, su origen y lo que ocurre al retirarlo o variarlo.

Quedan abiertos la justificación del rasgo que funda la razón y si es racional cuidar del propio futuro sin conexión directa. También el contenido de las exigencias legítimas, que Darwall vincula al contractualismo, y los puntos que la [v0.8](estudio_v08.md) dejó pendientes.

## Fuentes

- Parfit, D. (1984). *Reasons and Persons*. Oxford: Clarendon Press, parte III. [Presentación](https://en.wikipedia.org/wiki/Reasons_and_Persons)
- Korsgaard, C. M. (1989). «Personal Identity and the Unity of Agency: A Kantian Response to Parfit». *Philosophy & Public Affairs* 18 (2): 101–132. Reimpreso en *Creating the Kingdom of Ends* (1996). [Capítulo](https://www.cambridge.org/core/books/creating-the-kingdom-of-ends/personal-identity-and-the-unity-of-agency-a-kantian-response-to-parfit/AAAB38673F7668DA580C6FA8709F3FE1) · [Copia en DASH](https://dash.harvard.edu/server/api/core/bitstreams/7312037c-60a9-6bd4-e053-0100007fdf3b/content)
- Korsgaard, C. M. (1992). «The Sources of Normativity». Tanner Lectures on Human Values, pronunciadas en Clare Hall (Cambridge) el 16 y el 17 de noviembre de 1992, pp. 93–94, 97, 99, 101 y 106. [Copia en DASH](https://dash.harvard.edu/server/api/core/bitstreams/7312037c-6223-6bd4-e053-0100007fdf3b/content)
- Korsgaard, C. M. (1996). *The Sources of Normativity*. Cambridge: Cambridge University Press, lecciones 3 y 4. [Lección 4](https://www.cambridge.org/core/books/abs/sources-of-normativity/origin-of-value-and-the-scope-of-obligation/BEB86DB709E1416809F9FB7E99A5E194)
- Nagel, T. (1970). *The Possibility of Altruism*. Oxford: Clarendon Press.
- Nagel, T. (1986). *The View from Nowhere*. Nueva York: Oxford University Press, cap. VIII, apartado «Pleasure and Pain».
- Gewirth, A. (1978). *Reason and Morality*. Chicago: University of Chicago Press.
- Darwall, S. (2006). *The Second-Person Standpoint: Morality, Respect, and Accountability*. Cambridge (Mass.): Harvard University Press. [Reseña en NDPR](https://ndpr.nd.edu/reviews/the-second-person-standpoint-morality-respect-and-accountability/)
- Sidgwick, H. (1907). *The Methods of Ethics*, 7.ª ed., capítulo final. [Texto en Project Gutenberg](https://www.gutenberg.org/ebooks/46743)
- Wittgenstein, L. (1953). *Philosophische Untersuchungen*, § 243 y siguientes.
- *Stanford Encyclopedia of Philosophy*: [Agent-Relative and Agent-Neutral Reasons](https://plato.stanford.edu/entries/reasons-agent/) · [Personal Identity and Ethics](https://plato.stanford.edu/entries/identity-ethics/)
