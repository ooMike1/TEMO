# TEMO v0.27 · ¿Se puede afirmar o negar a Dios sin contradecirse?

¿Es posible que Dios sea la verdad, o se ha demostrado su imposibilidad? ¿Tiene sentido que Dios no exista si podemos pensarlo? ¿Puede negarse el bien objetivo sin caer en contradicción? **Las dos cosas pueden afirmarse sin contradicción: ni la existencia de Dios ni su imposibilidad están demostradas. El mal no contradice a un Dios bueno si Dios no puede hacer que criaturas libres elijan siempre el bien. Saberlo todo no exige reunir las verdades en un conjunto. Pensar a Dios tampoco decide: un ser que no puede faltar existe si es posible y falta si es posible que falte, y las dos cosas pueden pensarse. En cambio, negar que haya alguna verdad, o que alguna sea objetiva, se refuta a sí mismo. Lo demuestra la lógica, y la ciencia lo presupone. Pero de que haya verdad no se sigue que exista una Verdad primera, como advirtió Tomás de Aquino, ni que haya algo objetivamente bueno. Negar todo bien es coherente, salvo que conocer la verdad se tenga por un bien. Que la verdad, el bien y Dios sean una sola cosa es la premisa que haría funcionar el argumento entero, y es lo que queda por demostrar. La TEMO no afirma ni niega a Dios. Su objetividad no lo necesita, y sólo chocaría con un bien que dependiera de lo que Dios aprueba.** [Demostraciones en Lean](../lean/TEMO_v27.lean)

La [v0.26](TEMO_Tratado_v26.md) se conserva íntegra. Esta versión examina cinco preguntas planteadas durante la revisión.

## 1. El problema

Durante la revisión se plantearon cinco preguntas seguidas. Si es posible que Dios sea la verdad, o se ha demostrado racionalmente su imposibilidad. Si tiene sentido que Dios no exista cuando podemos pensarlo. Si puede negarse el bien objetivo, «también conocido como Dios», sin caer en contradicción. Se sostuvo además que es contradictorio usar un razonamiento lógico para negar que exista la verdad, o para negar que sea objetiva, y que la verdad existe y es científicamente demostrable.

Las cinco giran en torno a lo mismo: qué puede afirmarse o negarse sin contradicción. Un conjunto de afirmaciones es coherente si hay un modelo en que todas se cumplen. Una afirmación es un teorema de la lógica si se cumple en todos los modelos. Para mostrar que algo puede afirmarse sin contradicción basta un modelo. Para mostrar que negarlo es contradictorio hace falta una prueba.

La TEMO no había tratado nunca a Dios, pero tenía varias piezas. La [v0.4](TEMO_Tratado_v04.md#iii-el-bien-y-su-objetividad) definió la objetividad como «independencia de la aprobación particular del observador», no como «independencia de toda conciencia posible». La [v0.7](TEMO_Tratado_v07.md#un-testimonio-moral-que-otra-persona-comprende) probó que un testimonio no basta para distinguir un deber que no depende de la aprobación de otro que sí depende de ella. La [v0.18](TEMO_Tratado_v18.md#2-lo-no-refutado) separó lo no refutado de lo decidido. La [v0.25](TEMO_Tratado_v25.md#2-aceptar-que-hay-deberes-no-decide-nada) mostró que el nihilismo, la ética que no prohíbe nada, es una ética posible. Y la [v0.26](TEMO_Tratado_v26.md#2-el-dilema-del-origen) mostró que una intuición sólo indica algo mayor que la especie en condiciones que las intuiciones solas no comprueban.

## 2. El mal

J. L. Mackie sostuvo en 1955 que la creencia en Dios no sólo carece de apoyo racional, sino que es irracional: «several parts of the essential theological doctrine are inconsistent with one another». Según la *Internet Encyclopedia of Philosophy*, su tesis es que no pueden ser verdad a la vez que Dios es omnipotente, que es omnisciente, que es perfectamente bueno y que existe el mal. Mackie preguntó: «why could he not have made men such that they always freely choose the good?».

Alvin Plantinga respondió con la defensa del libre albedrío. Si Dios crea criaturas libres, lo que elijan no depende sólo de Dios, y puede que, cree las que cree, alguna elija alguna vez el mal. La misma enciclopedia recoge que hoy se acepta de forma general que esa situación es lógicamente posible.

**Modelo.** Dios hace real uno de los mundos a su alcance. Es bueno si ninguno de los mundos a su alcance vale más que el real. Hay tres mundos: sin criaturas libres, que vale 1; con criaturas libres que siempre eligen el bien, que vale 3; y con criaturas libres que a veces eligen el mal, que vale 2.

**Resultado.** Si está al alcance de Dios un mundo sin mal que vale más que cualquier mundo con mal, un Dios bueno no hace real un mundo con mal. En el modelo de Plantinga, Dios es bueno y hay mal: el mundo sin mal que valdría más existe, pero no está a su alcance, y el mundo sin mal que sí lo está vale menos que el real. Con un alcance sin límites, un Dios bueno haría real el mundo sin mal. [El problema del mal](../lean/TEMO_v27/Mal.lean)

**Lectura.** La premisa de Mackie tiene dos partes: que un mundo sin mal valga más que cualquiera con mal y que esté al alcance de Dios. Plantinga niega la segunda; otras respuestas niegan la primera. Las enumeraciones encuentran las dos clases de casos (sección 9). El modelo no muestra que la premisa de Plantinga sea verdadera. Muestra que es coherente, y eso basta para que el mal no pruebe que Dios es imposible. Si el mal hace a Dios improbable es otra pregunta, que esta versión no trata. Y si «Dios» sólo significa «el bien objetivo», el argumento de Mackie ni siquiera puede plantearse, porque necesita a alguien que elija el mundo real.

## 3. Saberlo todo

Patrick Grim usó el teorema de Cantor para sostener que no hay un conjunto de todas las verdades. Según la *Stanford Encyclopedia of Philosophy*, Grim cree que eso amenaza la omnisciencia porque un ser sólo podría saber todas las verdades si hubiera un conjunto de todas ellas. Plantinga respondió, en un intercambio con Grim publicado en 1993, que saber todas las verdades no exige ese conjunto. Señaló que un argumento paralelo prueba que no hay un conjunto de todas las proposiciones, y que aun así tiene sentido decir que toda proposición es verdadera o falsa.

**Resultado.** Ninguna colección tiene un elemento distinto para cada una de sus partes. Por eso, si las verdades forman una colección y para cada parte de ella hay en la colección una verdad distinta, hay contradicción. Que sean verdades no interviene: lo mismo vale para cualquier colección de proposiciones. En cambio, es coherente saber exactamente lo verdadero de cualquier colección, y también de todas las proposiciones a la vez, incluida la de que uno lo sabe todo. [Cantor](../lean/TEMO_v27/Omnisciencia.lean) [Saber todo sin conjunto](../lean/TEMO_v27/Omnisciencia.lean)

**Lectura.** La contradicción de Grim viene de exigir una colección con un elemento para cada una de sus partes, no de saber. En el lenguaje de Lean, un predicado puede cumplirse exactamente en las proposiciones verdaderas sin formar una colección de esa clase. Esto no decide qué son las proposiciones. Muestra que el argumento de Grim depende de tratarlas como elementos de un conjunto, como sostuvo Plantinga.

## 4. ¿Basta pensarlo?

Anselmo de Canterbury definió a Dios como «aliquid quo nihil maius cogitari possit», algo mayor que lo cual nada puede pensarse. Y argumentó que eso no puede estar sólo en el entendimiento: «id quo maius cogitari nequit, non potest esse in solo intellectu». Si estuviera sólo en él, podría pensarse algo mayor: lo mismo, existiendo también en la realidad.

Gaunilo respondió que, con el mismo razonamiento, existiría la isla más perfecta que pueda pensarse. Tomás de Aquino negó el paso del pensamiento a la realidad. Aunque todos entendieran así la palabra «Dios», no se seguiría que existe, salvo que se admita que existe algo mayor que lo cual nada puede pensarse, «and this precisely is not admitted by those who hold that God does not exist». Kant negó que existir haga mayor una cosa: «Sein ist offenbar kein reales Prädicat». Y añadió: «Hundert wirkliche Thaler enthalten nicht das Mindeste mehr, als hundert mögliche».

En 1974 Plantinga propuso una versión modal del argumento. Su forma básica es ésta: un ser que, si existe en algún mundo posible, existe en todos, existe si es posible.

**Modelo.** Hay mundos posibles, todos accesibles entre sí. Un ser no puede faltar si, cuando existe en un mundo, existe en todos. Algo es posible si se cumple en algún mundo. En el esquema de Anselmo, hay cosas ordenadas por grandeza, y algo es máximo si nada es mayor que ello.

**Resultado.** Si Dios no puede faltar y es posible, existe en todos los mundos, también en el real. Si no puede faltar y es posible que falte, falta en todos. Las dos posibilidades no caben a la vez. Si todo lo pensable fuera posible y pudieran pensarse las dos cosas, habría contradicción. Si además todo lo que se piensa existente puede pensarse no existente, un ser que no puede faltar no puede pensarse como posible. Y hay modelos de las dos respuestas: en uno Dios existe en todos los mundos y en otro en ninguno. [Basta pensarlo](../lean/TEMO_v27/Pensar.lean)

El esquema de Anselmo vale para cualquier clase de cosas: si de todo lo que no existe puede pensarse algo mayor, lo máximo no puede no existir. En una clase sin máximo no hay nada máximo, y el esquema no concluye nada. La premisa de Anselmo es coherente, y sin ella algo máximo puede no existir. [La isla de Gaunilo](../lean/TEMO_v27/Pensar.lean)

**Lectura.** El argumento modal es válido, pero su premisa decide la conclusión. Aceptar que Dios es posible es aceptar que existe, y aceptar que es posible que falte es aceptar que no existe. Pensar no dice cuál de las dos cosas es posible. Según la *Stanford Encyclopedia of Philosophy*, David Lewis sostuvo en 1970 que todos los argumentos ontológicos son inválidos o dan por supuesto lo que quieren probar. Aquí el argumento es válido, y el problema está en la premisa. En los *Diálogos* de Hume, Cleantes defiende el principio que la contradice: «Whatever we conceive as existent, we can also conceive as non-existent». Quien defiende el argumento tiene que negar ese principio para Dios.

Gaunilo tiene razón en que el esquema no dice nada de Dios en particular. Según la misma enciclopedia, Plantinga respondió que la grandeza de una isla no tiene un máximo intrínseco, porque siempre puede añadírsele una palmera; la enciclopedia objeta que no es seguro que más palmeras hagan siempre mayor una isla. En el modelo, la diferencia está en si la clase tiene máximo.

Una versión de la prueba ontológica de Gödel se ha comprobado con demostradores automáticos: sus axiomas son coherentes y la conclusión se sigue de ellos. Como aquí, eso muestra que el razonamiento es correcto, no que sus premisas sean verdaderas.

Descartes ofreció otra vía. La idea de un ser infinito no puede venir de alguien finito, salvo que la ponga en él un ser realmente infinito: «nisi ab aliquâ substantiâ, quae revera esset infinita, procederet». Hume respondió que la idea de Dios surge de reflexionar sobre nuestra propia mente y de «augmenting, without limit, those qualities of goodness and wisdom». Si la idea puede tener un origen natural, tenerla no indica más. Es el dilema del origen de la v0.26.

## 5. Dios como verdad

Agustín escribió: «ubi enim inveni veritatem, ibi inveni deum meum, ipsam veritatem». Donde encontró la verdad, encontró a su Dios, la verdad misma. En los *Soliloquios* argumentó que la verdad no puede desaparecer, porque entonces sería verdad que ha desaparecido. Antes, en el diálogo, Agustín concede a la Razón que nada puede ser verdadero si no existe la Verdad. En la traducción inglesa: «does it seem to you that anything can be true, and not be Truth? A. In no wise».

Tomás de Aquino sostuvo que el entender de Dios es «the measure and cause of every other being and of every other intellect». De ahí concluyó que Dios es «truth itself, and the sovereign and first truth». Él mismo se planteó como objeción el argumento de la revisión: quien niega que haya verdad concede que la hay, y Dios es la verdad. Y respondió: «The existence of truth in general is self-evident but the existence of a Primal Truth is not self-evident to us».

**Modelo.** Un ser es primero si su mente o su naturaleza es la medida de lo verdadero: algo es verdadero si y sólo si ese ser lo piensa.

**Resultado.** Alguna verdad existe: es un teorema de la lógica, sin premisas. Si el lenguaje puede decir «ninguna frase es verdadera», esa frase no puede ser verdadera. [Negar la verdad](../lean/TEMO_v27/Negar.lean) Con la premisa de Tomás, que las cosas son como Dios las piensa, hay un primero. Pero que haya verdades no basta: hay modelos sin ningún ser que sea su medida, y modelos con seres en que ninguno lo es. También es coherente que lo haya. [Lo general y lo primero](../lean/TEMO_v27/Bien.lean)

**Lectura.** La revisión tiene razón en que negar toda verdad se refuta a sí mismo. Pero «verdad» tiene dos sentidos. Que algo sea verdadero no puede negarse sin contradicción, y lo aceptan también los ateos. La Verdad como un ser cuya mente es la medida de todo es otra cosa, y negarla no se refuta a sí mismo. Pasar del primer sentido al segundo exige una premisa: la de Agustín, que nada es verdadero sin la Verdad, o la de Tomás, que las cosas son como Dios las piensa. Con ella, «Dios es la verdad» se sostiene. Sin ella, no se sigue. Y si «Dios» sólo significa que hay verdad, Dios existe, pero ese Dios no conoce, no quiere ni crea.

## 6. Dios como bien

En el *Eutifrón* de Platón, Sócrates pregunta «whether the pious or holy is beloved by the gods because it is holy, or holy because it is beloved of the gods». Tomás de Aquino sostuvo que «God alone is good essentially». Erik Wielenberg defiende un realismo normativo sin Dios: hay hechos normativos objetivos que no dependen de Dios. En la revisión se identificó el bien objetivo con Dios.

**Modelo.** En cada escenario, Dios aprueba unos actos. El bien depende de la aprobación si cambia cuando cambia lo que Dios aprueba. En el voluntarismo, lo bueno es lo que Dios aprueba, y Dios pudo aprobar lo contrario. En la lectura de Tomás, Dios aprueba lo que es bueno por sí, y no puede aprobar otra cosa. Un testimonio recoge qué aprueba Dios y qué es bueno en el escenario real.

**Resultado.** En el voluntarismo, el bien depende de la aprobación; en la otra lectura, no. Las dos dan los mismos datos en el escenario real, y ningún criterio sobre esos datos distingue si el bien depende de la aprobación. [Eutifrón](../lean/TEMO_v27/Bien.lean) Además, la distinción entre lo general y lo primero vale también para el bien: hay modelos con algo bueno y sin ningún ser que sea la medida del bien. [Lo general y lo primero](../lean/TEMO_v27/Bien.lean)

**Lectura.** Si lo bueno es lo que Dios aprueba, el bien depende de una aprobación, y choca con la objetividad de la v0.4 si Dios cuenta como observador. La lectura de Tomás encaja con ella. Como en la v0.7, ningún testimonio distingue las dos lecturas, porque en el mundo real coinciden.

La identificación de la revisión tiene tradición: Tomás dice que sólo Dios es bueno por esencia. Pero cambia la pregunta. Con ella, «Dios existe» significa «hay algo objetivamente bueno». Negarlo es el nihilismo moral, que es coherente (sección 7). El problema del mal desaparece, porque no hay quien elija el mundo real. Y el Dios que resulta no conoce ni quiere: es una medida, no una persona. Al revés, afirmar el bien objetivo no obliga a creer en un Dios personal, como sostiene Wielenberg.

## 7. Negar sin contradecirse

Platón usó contra Protágoras un argumento que se vuelve contra quien lo sostiene. Si toda opinión es verdadera para quien la tiene, Protágoras «acknowledges the truth of their opinion who believe his own opinion to be false». La *Stanford Encyclopedia of Philosophy* resume que el relativismo global se expone a la acusación de refutarse a sí mismo, porque «if all is relative, then so is relativism»; el local no, porque no necesita aplicarse a sí mismo. Mackie, en 1977, sostuvo que al hablar de moral nos comprometemos con valores y prescripciones objetivos, pero que no los hay.

**Modelo.** Cada frase es verdadera o no para cada perspectiva. Una frase es objetiva si es verdadera para todos o para nadie.

**Resultado.** Si una frase dice lo mismo para todos, es objetiva; luego «ninguna frase es objetiva» es falsa. Pero puede haber frases objetivas y otras que no lo son. [Negar la verdad](../lean/TEMO_v27/Negar.lean) Negar todo bien es coherente: hay un modelo con verdades en que nada es bueno y «nada es bueno» es verdadera para todos. Si conocer la verdad, cuando la hay, es un bien, entonces hay algo bueno: negar todo bien sólo se refuta con ese puente. [Negar el bien](../lean/TEMO_v27/Negar.lean)

**Lectura.** La revisión tiene razón en dos tesis. Negar toda verdad se contradice. Negar que alguna verdad sea objetiva también, si la negación vale para todos. No se contradice negar que lo sean algunas: que un helado esté rico puede depender de quien lo prueba. Por eso puede aceptarse que «2 + 2 = 4» es objetiva y negar, sin contradicción, que lo sea «torturar está mal». Es la posición de Mackie. La negación del bien objetivo sólo se refutaría con una premisa que una la verdad y el bien, como «conocer la verdad es bueno». Esa premisa es normativa. Si se acepta, el nihilismo se refuta, pero entonces es ella, y no la lógica, la que hace el trabajo.

## 8. Lo que decide la lógica

Hume dividió los objetos de la razón en dos clases: «Relations of Ideas, and Matters of Fact». Las primeras se demuestran. Las segundas no, porque su contrario no encierra contradicción: «That the sun will not rise to-morrow is no less intelligible a proposition, and implies no more contradiction than the affirmation, that it will rise». Kant concluyó que, para el uso especulativo de la razón, la realidad del ser supremo «zwar nicht bewiesen, aber auch nicht widerlegt werden kann». Después lo admitió como un postulado de la razón práctica.

**Lectura.** Los resultados anteriores separan lo que la lógica decide de lo que no decide. Decide lo que se cumple en todos los modelos: que hay alguna verdad y que no toda verdad es relativa. No decide lo que se cumple en unos modelos y en otros no: que exista un ser que sea la medida de lo verdadero o de lo bueno, que haya algo objetivamente bueno o que el sol salga mañana. La ciencia razona con lógica y además observa. Lo que la lógica demuestra vale también en ella, pero como condición y no como resultado: ningún experimento lo descubre ni podría refutarlo. Y saber que hay verdad objetiva no dice cuál es. La *Stanford Encyclopedia of Philosophy* lo recuerda: «if objective facts are those that do not depend on our mental activity, then they are precisely those facts that we can all be mistaken about». La v0.18 ya separó lo que es verdad de lo que puede saberse.

## 9. Enumeraciones

`TEMO_pruebas_v27.py` repite los resultados por enumeración, con la biblioteca estándar de Python. [Enumeraciones](TEMO_pruebas_v27.py)

- De 5.184 casos con tres mundos, en ninguno un Dios bueno hace real un mundo con mal si tiene a su alcance un mundo sin mal que vale más que cualquiera con mal. Dios es bueno y hay mal en 924. En 117, el mundo sin mal que valdría más existe pero no está a su alcance, como en Plantinga. En 807, ningún mundo sin mal vale más que todos los que tienen mal. Con un alcance sin límites quedan 168, y en todos ocurre lo segundo.
- En las 66.067 maneras de asignar a cada elemento de una colección de hasta 4 una parte de ella, la parte diagonal nunca queda asignada, y siempre hay más partes que elementos.
- De 62 modelos con 1 a 5 mundos, en 10 Dios no puede faltar, y en ellos existe en todos los mundos o en ninguno. En 4.164 casos con hasta 3 cosas, siempre que de todo lo que no existe puede pensarse algo mayor, lo máximo existe; hay algo máximo, y existe, en 645. Sin esa premisa, algo máximo no existe en 737. De 530 maneras de ordenar hasta 3 cosas por grandeza, 353 no tienen nada máximo.
- En 11 modelos hay alguna verdad y ningún ser; en 430 hay seres y ninguno es la medida de lo verdadero; en 140 alguno lo es. En las 12 aprobaciones con que el bien voluntarista depende de lo que Dios aprueba, hay una lectura con los mismos datos en el escenario real en la que no depende.
- En las 11 asignaciones coherentes de verdad a lenguajes de 1 a 4 frases que incluyen «ninguna frase es verdadera», siempre hay alguna verdad. De 656 tablas de verdad por perspectivas, en las 92 en que «ninguna frase es objetiva» dice lo mismo para todos, esa frase es objetiva y falsa; 368 tienen frases objetivas y otras que no. Negar todo bien es coherente en 12 modelos con verdades; con el puente que hace bueno conocer la verdad, los 28 modelos tienen algo bueno.

## 10. Qué cambia en la TEMO

**Las preguntas de la revisión.** Se responden con un alcance fijado. En los modelos de esta versión, Dios puede afirmarse y negarse sin contradicción. Las tesis de la revisión se conservan así:

- Que es contradictorio usar un razonamiento lógico para negar que exista la verdad: es un teorema.
- Que es contradictorio negar que la verdad sea objetiva: es un teorema si la negación vale para todas las verdades y para todos; la negación local es coherente.
- Que la verdad existe y es científicamente demostrable: la demuestra la lógica, y la ciencia la presupone.
- Que Dios es la verdad: es coherente con la premisa de Agustín o con la de Tomás, que no se siguen de que haya verdad.
- Que el bien objetivo es Dios: se conserva como hipótesis, no como definición.

**La objetividad de la v0.4.** No necesita a Dios ni lo excluye. Sólo chocaría con un bien que dependiera de lo que Dios aprueba. La TEMO no afirma ni niega a Dios.

**Lo que queda abierto.** Si conocer la verdad es un bien objetivo, lo que uniría la verdad y el bien. Si es posible que Dios exista o que falte. Si cualquier mundo con criaturas libres que Dios pudiera hacer real tendría algún mal. Y si el mal hace a Dios improbable, que esta versión no trata.

## 11. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) y las filas que añadieron la [v0.10](TEMO_Tratado_v10.md#9-supuestos-nuevos), la [v0.11](TEMO_Tratado_v11.md#7-supuestos-nuevos), la [v0.12](TEMO_Tratado_v12.md#8-supuestos-nuevos), la [v0.13](TEMO_Tratado_v13.md#7-supuestos-nuevos), la [v0.14](TEMO_Tratado_v14.md#8-supuestos-nuevos), la [v0.15](TEMO_Tratado_v15.md#7-supuestos-nuevos), la [v0.16](TEMO_Tratado_v16.md#8-supuestos-nuevos), la [v0.17](TEMO_Tratado_v17.md#11-supuestos-nuevos), la [v0.18](TEMO_Tratado_v18.md#11-supuestos-nuevos), la [v0.19](TEMO_Tratado_v19.md#10-supuestos-nuevos), la [v0.20](TEMO_Tratado_v20.md#10-supuestos-nuevos), la [v0.21](TEMO_Tratado_v21.md#10-supuestos-nuevos), la [v0.22](TEMO_Tratado_v22.md#9-supuestos-nuevos), la [v0.23](TEMO_Tratado_v23.md#9-supuestos-nuevos), la [v0.24](TEMO_Tratado_v24.md#11-supuestos-nuevos), la [v0.25](TEMO_Tratado_v25.md#10-supuestos-nuevos) y la [v0.26](TEMO_Tratado_v26.md#9-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Dios hace real un mundo a su alcance y es bueno si ninguno a su alcance vale más | Elección de representación | [v0.27](../lean/TEMO_v27/Mal.lean) | Sin alguien que elija, el argumento de Mackie no se plantea. [`el_problema_del_mal`](../lean/TEMO_v27/Mal.lean) |
| Dios no puede hacer real un mundo en que criaturas libres elijan siempre el bien | Supuesto descriptivo, el de Plantinga | [v0.27](../lean/TEMO_v27/Mal.lean) | Con un alcance sin límites, un Dios bueno no haría real un mundo con mal si otro sin mal vale más. [`el_problema_del_mal`](../lean/TEMO_v27/Mal.lean) |
| Las verdades forman una colección con una verdad distinta para cada parte de ella | Supuesto descriptivo, el de Grim | [v0.27](../lean/TEMO_v27/Omnisciencia.lean) | Sin él, saber exactamente lo verdadero es coherente. [`saber_todo_sin_conjunto`](../lean/TEMO_v27/Omnisciencia.lean) |
| Mundos posibles accesibles entre sí; un ser que no puede faltar | Elección de representación | [v0.27](../lean/TEMO_v27/Pensar.lean) | Si el ser puede faltar, que sea posible no implica que exista. [`basta_pensarlo`](../lean/TEMO_v27/Pensar.lean) |
| Todo lo pensable es posible | Supuesto epistemológico | [v0.27](../lean/TEMO_v27/Pensar.lean) | Con él y con poder pensar que Dios existe y que falta, hay contradicción. [`basta_pensarlo`](../lean/TEMO_v27/Pensar.lean) |
| De todo lo que no existe puede pensarse algo mayor | Premisa de Anselmo | [v0.27](../lean/TEMO_v27/Pensar.lean) | Sin ella, algo máximo puede no existir. [`la_isla_de_gaunilo`](../lean/TEMO_v27/Pensar.lean) |
| Las cosas son como Dios las piensa | Premisa de Tomás de Aquino | [v0.27](../lean/TEMO_v27/Bien.lean) | Sin ella, puede haber verdades, o bienes, sin ningún ser que sea su medida. [`lo_general_y_lo_primero`](../lean/TEMO_v27/Bien.lean) |
| El bien depende de la aprobación si cambia cuando cambia lo que Dios aprueba | Elección de representación | [v0.27](../lean/TEMO_v27/Bien.lean) | Si Dios no puede aprobar otra cosa, el bien no depende, y los datos reales no lo distinguen. [`eutifron`](../lean/TEMO_v27/Bien.lean) |
| Conocer la verdad, cuando la hay, es un bien | Premisa normativa, puente entre verdad y bien | [v0.27](../lean/TEMO_v27/Negar.lean) | Sin ella, negar todo bien es coherente. [`negar_el_bien`](../lean/TEMO_v27/Negar.lean) |
| La verdad existe y es científicamente demostrable | Tesis de la revisión | [v0.27](TEMO_Tratado_v27.md) | Que haya alguna verdad lo demuestra la lógica; la ciencia lo presupone. [`negar_la_verdad`](../lean/TEMO_v27/Negar.lean) |
| La verdad, el bien objetivo y Dios son una sola cosa | Tesis de la revisión, conservada como hipótesis | [v0.27](TEMO_Tratado_v27.md) | Sin la premisa de Agustín o la de Tomás, ni la verdad ni el bien exigen un ser que sea su medida. [`lo_general_y_lo_primero`](../lean/TEMO_v27/Bien.lean) |

## 12. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| El problema del mal (v0.27) | Mackie 1955 y Plantinga 1974, según la *Internet Encyclopedia of Philosophy* | La v0.27 separa las dos partes de la premisa de Mackie y comprueba que el modelo de Plantinga es coherente. |
| Cantor y saber todo sin conjunto (v0.27) | Grim 1984 y Plantinga y Grim 1993 | Coincide con Plantinga: la contradicción viene del conjunto, no de saber. |
| Basta pensarlo (v0.27) | Plantinga 1974, Lewis 1970 y el Cleantes de Hume 1779 | El argumento modal es válido; su premisa decide la conclusión, y la contraria también es pensable. |
| La isla de Gaunilo (v0.27) | Anselmo, Gaunilo, Tomás de Aquino y Kant | El esquema vale para cualquier clase de cosas; sin la premisa de Anselmo, algo máximo puede no existir. |
| Lo general y lo primero (v0.27) | Agustín y Tomás de Aquino | Que haya verdad no implica una Verdad primera, como respondió Tomás a la objeción. |
| Eutifrón (v0.27) | Platón y Wielenberg 2014 | El voluntarismo choca con la objetividad de la v0.4; la lectura de Tomás, no. Los datos reales no distinguen las dos. |
| Negar la verdad y negar el bien (v0.27) | Platón, Mackie 1977 y la *Stanford Encyclopedia of Philosophy* | El relativismo global se refuta; el local y el nihilismo, no, salvo con un puente entre verdad y bien. |

## 13. Balance

La aportación principal es separar lo que la lógica decide sobre Dios de lo que no decide. Decide que hay verdad y que no toda verdad es relativa. No decide si existe un ser que sea la medida de lo verdadero o de lo bueno: hay modelos con él y sin él. Los argumentos más conocidos contra Dios, el del mal y el de la omnisciencia, no prueban su imposibilidad, y los argumentos a partir de su idea no prueban su existencia. Las tesis de la revisión sobre la verdad son teoremas. La que une la verdad, el bien y Dios queda como hipótesis, y la TEMO la conserva sin tomarla por definición.

Siguen abiertos el puente entre verdad y bien, la posibilidad de que Dios exista o falte, el problema del mal en términos de probabilidad y los puntos pendientes de las versiones anteriores.

## Fuentes

- Agustín de Hipona. *Confesiones*, X, 24, 35. [The Latin Library](https://www.thelatinlibrary.com/augustine/conf10.shtml)
- Agustín de Hipona. *Soliloquios*, II, 2. Traducción inglesa de C. C. Starbuck. [New Advent](https://www.newadvent.org/fathers/170302.htm)
- Anselmo de Canterbury. *Proslogion*, II. [The Latin Library](https://www.thelatinlibrary.com/anselmproslogion.html)
- Benzmüller, C. y Woltzenlogel Paleo, B. (2014). «Formalization, Mechanization and Automation of Gödel's Proof of God's Existence». ECAI 2014. [arXiv 1308.4526](https://arxiv.org/abs/1308.4526)
- Descartes, R. (1641). *Meditationes de prima philosophia*, III. [The Latin Library](https://www.thelatinlibrary.com/descartes/des.med3.shtml)
- Grim, P. (1984). «There Is No Set of All Truths». *Analysis* 44 (4): 206–208. [DOI 10.1093/analys/44.4.206](https://doi.org/10.1093/analys/44.4.206)
- Hume, D. (1748). *An Enquiry Concerning Human Understanding*, secciones II y IV. [Project Gutenberg, libro 9662](https://www.gutenberg.org/ebooks/9662)
- Hume, D. (1779). *Dialogues Concerning Natural Religion*, parte IX. [Project Gutenberg, libro 4583](https://www.gutenberg.org/ebooks/4583)
- *Internet Encyclopedia of Philosophy*. [«The Logical Problem of Evil»](https://iep.utm.edu/evil-log/). Cita a Mackie (1955, 200 y 209) y a Plantinga.
- Kant, I. (1781). *Kritik der reinen Vernunft*. Akademie-Ausgabe III, [401](https://korpora.org/kant/aa03/401.html) y [426](https://korpora.org/kant/aa03/426.html).
- Kant, I. (1788). *Kritik der praktischen Vernunft*. Akademie-Ausgabe V, [124](https://korpora.org/kant/aa05/124.html).
- Mackie, J. L. (1955). «Evil and Omnipotence». *Mind* 64 (254): 200–212. [DOI 10.1093/mind/lxiv.254.200](https://doi.org/10.1093/mind/lxiv.254.200)
- Plantinga, A. y Grim, P. (1993). «Truth, Omniscience, and Cantorian Arguments: An Exchange». *Philosophical Studies* 71 (3): 267–306. [DOI 10.1007/BF00989730](https://doi.org/10.1007/BF00989730)
- Platón. *Eutifrón*, 10a. Traducción inglesa de B. Jowett. [Project Gutenberg, libro 1642](https://www.gutenberg.org/ebooks/1642)
- Platón. *Teeteto*, 171a. Traducción inglesa de B. Jowett. [Project Gutenberg, libro 1726](https://www.gutenberg.org/ebooks/1726)
- *Stanford Encyclopedia of Philosophy*. [«Moral Anti-Realism»](https://plato.stanford.edu/entries/moral-anti-realism/), [«Omniscience»](https://plato.stanford.edu/entries/omniscience/), [«Ontological Arguments»](https://plato.stanford.edu/entries/ontological-arguments/) y [«Relativism»](https://plato.stanford.edu/entries/relativism/).
- Tomás de Aquino. *Summa theologiae*, I, q. 2, a. 1; q. 6, a. 3; q. 16, a. 5. Traducción inglesa de los dominicos de la provincia inglesa. New Advent: [q. 2](https://www.newadvent.org/summa/1002.htm), [q. 6](https://www.newadvent.org/summa/1006.htm) y [q. 16](https://www.newadvent.org/summa/1016.htm).
- Wielenberg, E. J. (2014). *Robust Ethics: The Metaphysics and Epistemology of Godless Normative Realism*. Oxford University Press. [DOI 10.1093/acprof:oso/9780198714323.001.0001](https://doi.org/10.1093/acprof:oso/9780198714323.001.0001)
