# TEMO · Estudio formal y comprobable de la ética

**v0.42** · **Español** · [Català](README.ca.md) · [English](README.en.md)

Esta **investigación abierta y verificada** es un **estudio formal y comprobable de la ética** que muestra **qué principios se contradicen solos y qué actuaciones se sostienen una vez elegidas unas premisas explícitas**, trazando además **dónde cae la frontera —y dónde se solapan— lo objetivo y lo subjetivo en la moral**. Avanza por entregas revisables, con cada resultado formal demostrado en Lean 4 y cada modelo finito comprobado por enumeración en Python. *(La sigla TEMO conserva el nombre original del proyecto, Teoría Existencial de la Moral Objetiva; los nombres de archivo mantienen «Tratado» por continuidad.)* La [síntesis](TEMO_Tratado.md) reúne los resultados, y las [versiones](versiones/README.md) conservan cada paso.

## La teoría

La TEMO parte de la experiencia consciente. El bien incluye la continuidad de esa experiencia, el bienestar, la autonomía y la integridad. No hay una medida única que los reduzca a un número ni que compare a unas personas con otras. La justicia limita los medios: el beneficio de la mayoría, la necesidad o el conocimiento no dan por sí solos autoridad sobre nadie. Cinco normas, N1 a N5, proponen:

- tener en cuenta el sufrimiento;
- la imparcialidad;
- no someter a nadie sin justificación;
- el consentimiento válido;
- y la defensa limitada.

Son propuestas, no verdades demostradas. La [v0.33](versiones/TEMO_Tratado_v33.md) separa de ellas un núcleo sobre los límites de la autoridad, que una moral objetiva no puede negar sin contradecirse, y la [v0.34](versiones/TEMO_Tratado_v34.md) fija su alcance real al cruzarlo con el anonimato y «deber implica poder».

Visto en conjunto —y comprobado como sistema único en la [v0.42](versiones/TEMO_Tratado_v42.md)—, el proyecto traza tres zonas:
- **Objetiva:** la lógica, los límites que impiden mandatos contradictorios, tiranías o deberes incompatibles ([v0.33](versiones/TEMO_Tratado_v33.md), [v0.34](versiones/TEMO_Tratado_v34.md)), y las consecuencias estructurales de cooperar, cuidar, descentralizar, repartir riesgo, controlar el poder o separar esfera privada y cargo común ([v0.35](versiones/TEMO_Tratado_v35.md)–[v0.41](versiones/TEMO_Tratado_v41.md)).
- **De solapamiento:** el sufrimiento y el bienestar (vividos por sujetos, pero reales con independencia de quien los juzga), el consentimiento, la confianza y los vínculos nacidos de aceptación o dependencia creada (decisiones y actos que pasan a atar objetivamente), la prudencia según lo que cada uno conoce y la responsabilidad por daño, riesgo compartido y vigilancia recíproca ([v0.22](versiones/TEMO_Tratado_v22.md), [v0.24](versiones/TEMO_Tratado_v24.md), [v0.25](versiones/TEMO_Tratado_v25.md), [v0.32](versiones/TEMO_Tratado_v32.md), [v0.38](versiones/TEMO_Tratado_v38.md)–[v0.41](versiones/TEMO_Tratado_v41.md)).
- **Subjetiva:** los proyectos de vida propios, la elección de afectos y cuidado preferente con recursos propios dentro de los límites de justicia ([v0.36](versiones/TEMO_Tratado_v36.md), [v0.41](versiones/TEMO_Tratado_v41.md)), la entrega por encima del deber y el compromiso inicial con las propuestas con contenido ([v0.22](versiones/TEMO_Tratado_v22.md)).

El método no busca demostrar la teoría a cualquier precio, sino averiguar en qué condiciones vale y dónde falla. Cada enunciado se clasifica como definición, premisa, teorema, contramodelo o pregunta abierta. Además, se comprueba qué ocurre al retirar cada premisa.

## Hallazgos

- **De mis razones a las tuyas.** Quien reconoce que otro sufre puede seguir sin ninguna razón para evitarlo, aunque razone con lógica, persiga sus propios fines y no le importen los nombres. Cada argumento para pasar de las razones propias a las ajenas añade una premisa: la identidad personal de Parfit, el fundamento de la razón, la interpelación o la exigencia. Y que un resultado sea mejor para el conjunto no dice quién puede decidir por quién. ([v0.6](versiones/TEMO_Tratado_v06.md), [v0.7](versiones/TEMO_Tratado_v07.md), [v0.9](versiones/TEMO_Tratado_v09.md))
- **Daños de distinta gravedad.** Sin premisas que cambien un daño por otro, sólo se sigue la dominancia: es peor lo que no es mejor en nada y es peor en algo. Sostener que ninguna cantidad de molestias pesa más que una muerte tiene un precio, y hay que pagar uno de tres:
  - aceptar que bastantes daños leves superan a uno grave;
  - admitir un salto entre gravedades;
  - o renunciar a la transitividad (Norcross 1997; Temkin 1996; Scanlon 1998).

  Si una muerte pesa por el futuro que quita, una clase de daños que no se suman contiene todas las muertes o ninguna; sólo se salva midiendo la voluntad de vivir (Harris 1985). Si qué daños cuentan depende de la distancia entre ellos, siempre hay algún menú en el que lo elegido depende de qué otras opciones se ofrecen (Voorhoeve 2014). ([v0.10](versiones/TEMO_Tratado_v10.md), [v0.14](versiones/TEMO_Tratado_v14.md), [v0.16](versiones/TEMO_Tratado_v16.md))
- **Pactos y terceros.** Si el consentimiento es el único criterio, un cártel sin fuerza ni engaño es lícito. Para condenarlo hay que admitir que un pacto puede ser injusto aunque cada uno de sus actos sea lícito por separado, y cada criterio que lo admite tiene un coste. ([v0.17](versiones/TEMO_Tratado_v17.md))
- **Saber y no saber.**
  - Cuando la experiencia no decide, dar por cierto lo que nadie ha refutado lleva a aceptar a la vez una afirmación y su contraria.
  - Una señal sólo es indicio si es más frecuente donde la afirmación es verdadera.
  - Ningún experimento decide si otro siente, y tratar como alguien que siente a quien la experiencia no descarta es la regla segura más estrecha (Birch 2024).
  - Para quien la oye, toda la verdad nunca es peor que una mentira, pero una verdad suelta entre creencias falsas puede empeorar una elección.
  - Para quien decide bien, saber algo gratis nunca empeora lo que cabe esperar (Good 1967), aunque puede empeorar un caso concreto.

  ([v0.18](versiones/TEMO_Tratado_v18.md), [v0.20](versiones/TEMO_Tratado_v20.md), [v0.29](versiones/TEMO_Tratado_v29.md))
- **Más vidas.** Más vidas mejoran el mundo, sin sumar el bien de unos con el de otros, cuando la cooperación voluntaria mejora a quienes ya existen sin empeorar a nadie. Esa vía se detiene cuando más gente deja menos para cada uno. Desde ahí sólo la suma pide más vidas, hasta la conclusión repugnante de Parfit (1984). Añadir a alguien que no cambia la vida de nadie no es mejor ni peor, y esa neutralidad no puede ser igualdad (Broome 2004). ([v0.19](versiones/TEMO_Tratado_v19.md))
- **Lo mejor y lo debido.**
  - Lo objetivamente mejor no obliga sin otra premisa. Con diez mineros atrapados en uno de dos pozos, lo debido es un acto que se sabe que no es el mejor (Kolodny y MacFarlane 2010).
  - La regla de no desperdiciar no obliga a sacar al niño del estanque si mojarse cuesta algo (Singer 1972). La de sumar obliga también a lanzarse sobre una granada y no deja nada por encima del deber (Urmson 1958).
  - Si lo debido es coherente al quitar y añadir opciones, de él sale un único «mejor», y ese «mejor» devuelve el mismo deber. Los dos se definen el uno por el otro (Arrow 1959; Sen 1971).

  ([v0.22](versiones/TEMO_Tratado_v22.md), [v0.23](versiones/TEMO_Tratado_v23.md))
- **Confianza y deberes aceptados.** Confiar en alguien no basta para exigirle nada si no se ve lo que gana. Sí puede crear un deber callado de cuidar a quien confió (Løgstrup 1956), y la aceptación lo vuelve exigible. Aceptar que hay deberes sólo descarta el nihilismo y no resuelve ningún caso. Y lo que uno acepta sólo ante sí mismo puede soltarlo (Hobbes 1651). ([v0.24](versiones/TEMO_Tratado_v24.md), [v0.25](versiones/TEMO_Tratado_v25.md))
- **Intuiciones.** Una intuición sólo es indicio de una verdad si es más frecuente donde esa verdad se cumple. Si sale sólo de un origen evolutivo y cultural que no sigue a la verdad, no lo es, por muchos que coincidan (Street 2006). Las coincidencias sólo suman si vienen de fuentes independientes (Sidgwick 1907). ([v0.26](versiones/TEMO_Tratado_v26.md))
- **Dios, la verdad y el bien.**
  - Ni la existencia de Dios ni su imposibilidad están demostradas. El mal no contradice a un Dios bueno si Dios no puede hacer que criaturas libres elijan siempre el bien (Plantinga frente a Mackie). Pensar en un ser que no puede faltar tampoco decide nada, porque puede pensarse que existe y que falta.
  - Negar que haya alguna verdad se refuta a sí mismo. Negar todo bien no se refuta, salvo que conocer la verdad se tenga por un bien. Y no poder negar a Dios no prueba que exista.
  - Que haya un bien objetivo encaja mejor con Dios que con una teoría sin valores, pero no mejor que con un realismo sin Dios. Ninguna hipótesis encaja mejor que otra con todo lo que podría pasar (Hume 1779; Draper 1989).
  - Que lo bueno sea mejor no hace bueno lo mejor ni garantiza un bien supremo (Brogan 1919; Chisholm y Sosa 1966; Leibniz 1710).
  - «Lo mejor es bueno» hace buena la verdad, pero borra el mal menor; «bueno es mejor que malo» lo respeta. Si lo mejor en términos absolutos es aquello frente a lo cual todo lo conocido comparable es malo o peor, siempre existe entre opciones finitas sin empates. Pero exigir que sea bueno sólo añade algo donde no se conoce nada bueno comparable, y ahí hace bueno lo malo (Hansson y Grüne-Yanoff 2022).
  - Si lo mejor en términos objetivos es el mejor bien conocido, siempre es bueno y ningún mal pasa por bueno, pero puede faltar. Lo mejor conocido, lo que nada de lo conocido supera, puede ser el menos malo hasta que se conozca algo mejor. Es objetivo si el juicio es igual para todos, aunque cada uno conozca cosas distintas.

  ([v0.27](versiones/TEMO_Tratado_v27.md), [v0.28](versiones/TEMO_Tratado_v28.md), [v0.29](versiones/TEMO_Tratado_v29.md), [v0.30](versiones/TEMO_Tratado_v30.md), [v0.31](versiones/TEMO_Tratado_v31.md), [v0.32](versiones/TEMO_Tratado_v32.md))
- **Lo que no puede negarse y sus límites.** Una moral objetiva no puede mandar a nadie una cosa y su contraria (Kant 1797). Con esa condición, nada que puedan tener a la vez dos partes enfrentadas da autoridad por sí solo: ni poder hacer algo, ni necesitarlo, ni saber más, ni quererlo para los propios fines, ni tomarlo por el mal menor. Las premisas de la TEMO que lo dicen forman su núcleo. Lo que cuenta como bien, la imparcialidad y la defensa siguen como propuestas, porque negarlos no lleva a contradicción (Mill 1863). Quien admita dilemas verá dilemas donde aquí hay contradicciones (Marcus 1980). Sin embargo, no deber obedecer no prohíbe todavía forzar: pasar a la prohibición de someter exige una premisa puente, y la lógica sola admite la moral vacía. Al añadir el anonimato cae el privilegio de un solo tirano, pero ninguna precedencia anónima desempata un choque simétrico. Con mundos posibles, «deber implica poder» (Kant 1793) separa al ser incapaz del agente moral, la aglomeración marca la frontera exacta con los dilemas (Williams 1965) y la realizabilidad conjunta entre varias personas atrapa los choques físicos entre agentes distintos (Steiner 1994). ([v0.33](versiones/TEMO_Tratado_v33.md), [v0.34](versiones/TEMO_Tratado_v34.md))
- **Libertad propia y «no desperdiciar».** Proteger una esfera personal (N3) y no elegir algo peor para todos que otra opción chocan si al menos dos personas se entrometen en lo ajeno (Sen 1970). Basta que una sea tolerante para que coincidan sin ciclos. Leer N3 como juego de decisiones libres evita el ciclo con preferencias separables pero desperdicia (Nozick 1974); un pacto voluntario (N4) recupera «no desperdiciar» sin imponer nada, aunque se deshace sin compromiso vinculante. Y si las preferencias se invierten según lo que haga el otro, N3 forma un ciclo por sí sola sin usar «no desperdiciar», sin equilibrio puro ni pacto que mejore a ambos (Gibbard 1974). ([v0.35](versiones/TEMO_Tratado_v35.md))
- **El amor como propuesta de valor.** La TEMO adopta el amor universal práctico (cuidado voluntario de toda conciencia) como propuesta explícita subordinada a la justicia (N3–N4), no deducible por lógica. El cuidado mutuo estabiliza sin fuerza el acuerdo de la v0.35 y mueve a ayudar más allá del deber (Frankfurt 1999), pero el cuidado unilateral expone a la explotación. El amor selectivo puede perjudicar a terceros y rompe el anonimato (Williams 1981); el universal es anónimo pero empata en choques simétricos. Ningún amor autoriza a imponer «el bien» por la fuerza (Mill 1859), y bajo «deber implica poder» sólo puede exigirse el cuidado voluntario, nunca un sentimiento involuntario (Kant 1785). ([v0.36](versiones/TEMO_Tratado_v36.md))
- **Decisiones en grupo y descentralización.** Sin unanimidad, el veto convierte el punto de partida en privilegio oculto, mientras que la mayoría entra en ciclos donde decide quien fija el orden de votación (Condorcet 1785) y puede perjudicar a minorías. La descentralización gana en asuntos separables, información local (Hayek 1945) y salida voluntaria (N4), pero falla sola ante daños a terceros, bienes compartidos y minorías atrapadas sin salida. La subsidiariedad —decisión local en lo separable más suelo común mínimo— supera a ambos extremos mientras el suelo común no se corrompa. ([v0.37](versiones/TEMO_Tratado_v37.md))
- **Daño, reparación, previsibilidad y responsabilidad.** Medir el daño por su coste de reparación a precio de mercado da objetividad en bienes materiales sustituibles, pero falla si omite el **daño moral** —que además no se repara sólo con dinero, sin reconocimiento—, si tasa daños corporales por ingresos (contra N2) o si fija un precio finito a la muerte (superado por bastantes daños leves, v0.15). Bajo «deber implica poder» (v0.34), una muerte irreparable exige mitigación y reconocimiento, no lo imposible. Mezclar el principio de control con el daño efectivo en una sola vara es contradictorio (suerte moral: Williams 1976; Nagel 1979), y desdoblar *culpa* y *deber de reparar* lo resuelve. Además, la estructura causal separa usar el daño como medio (N3) de causarlo como efecto colateral previsto —que aún exige necesidad, proporcionalidad y reparación (McIntyre 2023)—, y la responsabilidad por abuso previsible resuelve la cadena ante un tercero libre sin eximirlo nunca (Hart y Honoré 1959). ([v0.38](versiones/TEMO_Tratado_v38.md))
- **Reparación social, accidentes sin culpa y riesgo compartido.** Ante un accidente imprevisible grande, ningún reparto entre los dos inocentes evita arruinar al menos a uno, mientras que un fondo compartido entre participantes de la actividad común repara el daño sin arruinar ni empeorar a nadie (Calabresi 1965; Ripstein 2026). Esa carga se funda en compartir la actividad o un acuerdo previo (N4) sin tocar a terceros ajenos (N3) ni atribuir culpa colectiva (Smiley 2022); en infortunios totalmente ajenos a toda actividad o pacto, la solidaridad exige una propuesta adicional (N1 o v0.36). Un fondo ciego que cubra también imprudencias evitables vuelve dominante ser imprudente y empeora a todos, mientras que filtrarlo por previsibilidad —sólo mala suerte bruta (Dworkin 2000)— devuelve la prudencia como único equilibrio. Y si un culpable no puede pagar, el respaldo con derecho de recobro repara a la víctima sin borrar la deuda ni suplir el reconocimiento moral (Coleman 2001). ([v0.39](versiones/TEMO_Tratado_v39.md))
- **Control del árbitro y reciprocidad de la responsabilidad.** En cualquier organización finita, una vigilancia puramente jerárquica deja siempre al menos una cima sin vigilante; vigilar a todos sin autojuicio exige un ciclo recíproco. Si el árbitro juzga sus propios abusos o queda fuera de la norma que exige a los ciudadanos, abusar le conviene estrictamente (Locke 1689; Rundle 2026). Los contrapesos mutuos frenan la corrupción unilateral (Montesquieu 1748), pero permiten la colusión si falta transparencia o falta capacidad ciudadana de revocar; cerrar el circuito completo (Madison 1788) deja la honestidad como único equilibrio y devuelve su ventaja a la subsidiariedad, con el límite de que demasiadas capas de burocracia acaban costando más que la corrupción evitada. ([v0.40](versiones/TEMO_Tratado_v40.md))
- **Vínculos cercanos frente a imparcialidad.** Priorizar a los propios seres queridos bajo una regla relacional («cada cual cuida de los suyos») cumple el anonimato bajo cualquier cambio de nombres (imparcialidad de segundo nivel: Barry 1995; Hooker 2013), a diferencia del privilegio nominal. La frontera práctica separa la esfera privada —legítima con recursos propios sin dañar a terceros— del cargo común, donde favorecer a un allegado con menos mérito es nepotismo y exige recusación (v0.40). Ningún vínculo autoriza a dañar a un tercero inocente (N3); ante urgencias extremas ajenas (Scheffler 1997), conciliar vínculos y ayuda exige fijar un umbral explícito, y los deberes especiales legítimos nacen de aceptación libre o dependencia creada, nunca de etiquetas grupales impuestas (Jeske 2026). ([v0.41](versiones/TEMO_Tratado_v41.md))
- **Prueba conjunta unificada y mapa de las tres zonas.** Los siete pilares construidos de la v0.33 a la v0.41 conviven sin contradicción en un único modelo no vacío y sin sumas interpersonales coercitivas (Tarski 1936; Hodges 2020). Ningún pilar es redundante: en una prueba de estrés de 128 combinaciones (`2⁷`), retirar cualquier pilar rompe un teorema concreto y sólo la configuración completa pasa las siete pruebas. A la vez, existen múltiples sociedades TEMO igualmente válidas que discrepan legítimamente en la zona de solapamiento (pluralismo razonable: Rawls 1993; Wenar 2025), separando formalmente la zona objetiva (invariante en toda sociedad válida), la de solapamiento (plural entre sociedades) y la subjetiva (opciones privadas opuestas dentro de la misma sociedad). ([v0.42](versiones/TEMO_Tratado_v42.md))

## Qué no se afirma

- **La TEMO no queda demostrada.** Los teoremas valen bajo sus premisas. Cada auditoría dice cuáles son y qué pasa al retirarlas.
- **Muchos resultados son casi inmediatos** una vez fijado el modelo. Lo sustantivo son los contramodelos, que muestran qué premisa hace falta, y los resultados generales.
- **No se reclama originalidad para cada resultado.** Casi todas las ideas son de autores conocidos. La aportación es comprobarlas juntas, con las premisas a la vista.
- **Los modelos son pequeños y finitos**, salvo en los teoremas generales.

## Comprobación

- **Lean.** Hay 516 teoremas en Lean 4.19.0, con Mathlib fijada en una versión concreta. Ninguno usa `sorry` ni declara axiomas propios. Como mucho, dependen de los tres axiomas lógicos estándar de Lean: `propext`, `Classical.choice` y `Quot.sound`. [`lean/TEMO.lean`](lean/TEMO.lean) reúne los 107 resultados principales.
- **Python.** Hay 39 programas que sólo usan la biblioteca estándar y repiten los modelos finitos caso por caso.
- **Registro.** La última verificación completa ejecutó 84 órdenes, todas sin error, y está en el [registro](versiones/TEMO_resultados_v42.txt).

Para repetirla, con [elan](https://lean-lang.org/install/manual/) instalado:

```bash
lake exe cache get Mathlib.Logic.Equiv.Basic Mathlib.Order.Bounds.Basic Mathlib.Data.Finset.Card
lake build
./verificar.sh
```

## Estructura

- [`TEMO_Tratado.md`](TEMO_Tratado.md): la síntesis.
- [`versiones/`](versiones/README.md): desarrollo, auditoría, pruebas y registro de cada entrega, de la v0.4 a la v0.42, y el historial.
- [`lean/`](lean/TEMO.lean): una carpeta de módulos y una raíz por versión, y la entrada común `TEMO.lean`.
- [`verificar.sh`](verificar.sh): compila y ejecuta todo.

## Licencia y autoría

Los textos están bajo [CC BY 4.0](LICENSE-CC-BY-4.0.txt). El código (Lean, Python y scripts) está bajo [Apache 2.0](LICENSE). Las citas de otros autores no quedan cubiertas por estas licencias.

Investigación de Miquel Rodríguez Gámez (`ooMike1`), construida sobre la obra de los autores citados y desarrollada en diálogo con asistentes de IA. Lean comprueba las demostraciones; las premisas y la lectura de los autores quedan a juicio del lector.

## Fuentes principales

- Arrow, K. J. (1959). «Rational Choice Functions and Orderings». *Economica*, nueva serie, 26: 121–127.
- Barry, B. (1995). *Justice as Impartiality*. Oxford University Press. Citado según Jollimore (2026), «Impartiality», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/impartiality/)
- Birch, J. (2024). *The Edge of Sentience: Risk and Precaution in Humans, Other Animals, and AI*. Oxford University Press. [Acceso abierto](https://researchonline.lse.ac.uk/id/eprint/126246)
- Bok, H. (2014). «Baron de Montesquieu, Charles-Louis de Secondat». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/montesquieu/)
- Brogan, A. P. (1919). «The Fundamental Value Universal». *The Journal of Philosophy, Psychology and Scientific Methods* 16 (4): 96–104. [DOI 10.2307/2940361](https://doi.org/10.2307/2940361)
- Broome, J. (2004). *Weighing Lives*. Oxford University Press.
- Calabresi, G. (1965). «The Decision for Accidents: An Approach to Nonfault Allocation of Costs». *Harvard Law Review* 78 (4): 713–745. Citado según Ripstein (2026), «Theories of the Common Law of Torts», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/tort-theories/)
- Chisholm, R. M. y Sosa, E. (1966). «On the Logic of "Intrinsically Better"». *American Philosophical Quarterly* 3: 244–249.
- Coleman, J. L. (2001). *The Practice of Principle: In Defence of a Pragmatist Approach to Legal Theory*. Oxford University Press. Citado según Ripstein (2026), «Theories of the Common Law of Torts», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/tort-theories/)
- Condorcet, N. de (1785). *Essai sur l'application de l'analyse à la probabilité des décisions rendues à la pluralité des voix*. París. Citado según List (2022), «Social Choice Theory», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/social-choice/)
- Draper, P. (1989). «Pain and Pleasure: An Evidential Problem for Theists». *Noûs* 23 (3): 331–350. [DOI 10.2307/2215486](https://doi.org/10.2307/2215486)
- Dworkin, R. (2000). *Sovereign Virtue*. Cambridge, MA: Harvard University Press. Citado según Lippert-Rasmussen (2023), «Justice and Bad Luck», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/justice-bad-luck/)
- Follesdal, A. (2022). «Federalism». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/federalism/)
- Frankfurt, H. (1999). «Autonomy, Necessity, and Love». En *Necessity, Volition, and Love*, pp. 129–141. Cambridge University Press. Citado según Helm (2021), «Love», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/love/)
- Gibbard, A. (1974). «A Pareto-Consistent Libertarian Claim». *Journal of Economic Theory* 7 (4): 388–410.
- Good, I. J. (1967). «On the Principle of Total Evidence». *The British Journal for the Philosophy of Science* 17 (4): 319–321. [DOI 10.1093/bjps/17.4.319](https://doi.org/10.1093/bjps/17.4.319)
- Hansson, S. O. y Grüne-Yanoff, T. (2022). «Preferences». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/preferences/)
- Harris, J. (1985). *The Value of Life: An Introduction to Medical Ethics*. Londres: Routledge.
- Hart, H. L. A. y Honoré, T. (1985 [1959]). *Causation in the Law*, 2.ª ed. Oxford University Press. Citado según Moore (2024), «Causation in the Law», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/causation-law/)
- Hayek, F. A. (1945). «The Use of Knowledge in Society». *American Economic Review* 35 (4): 519–530. Citado según Schmidtz y Boettke (2025), «Friedrich Hayek», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/friedrich-hayek/)
- Hobbes, T. (1651). *Leviathan*, caps. 14 y 26. [Project Gutenberg](https://www.gutenberg.org/ebooks/3207)
- Hodges, W. (2020 [2001]). «Model Theory». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/model-theory/)
- Hooker, B. (2013). «Egoism, Partiality, and Impartiality». En R. Crisp (ed.), *The Oxford Handbook of the History of Ethics*, pp. 719–728. Oxford University Press. Citado según Jollimore (2026), «Impartiality», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/impartiality/)
- Hume, D. (1779). *Dialogues Concerning Natural Religion*, parte XI. [Project Gutenberg](https://www.gutenberg.org/ebooks/4583)
- Jeske, D. (2026 [2002]). «Special Obligations». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/special-obligations/)
- Jollimore, T. (2026 [2002]). «Impartiality». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/impartiality/)
- Kant, I. (1785). *Grundlegung zur Metaphysik der Sitten*, sección primera. Akademie-Ausgabe IV, 399. [korpora.org](https://korpora.org/kant/aa04/399.html)
- Kant, I. (1793). *Die Religion innerhalb der Grenzen der bloßen Vernunft*, primer tratado. Akademie-Ausgabe VI, 50. [korpora.org](https://korpora.org/kant/aa06/050.html)
- Kant, I. (1797). *Die Metaphysik der Sitten*, Einleitung. Akademie-Ausgabe VI, 224. [korpora.org](https://korpora.org/kant/aa06/224.html)
- Kolodny, N. y MacFarlane, J. (2010). «Ifs and Oughts». *The Journal of Philosophy* 107: 115–143.
- Leibniz, G. W. (1710). *Theodicy*, parte I, § 8. Trad. de E. M. Huggard. [Project Gutenberg](https://www.gutenberg.org/ebooks/17147)
- Lippert-Rasmussen, K. (2023). «Justice and Bad Luck». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/justice-bad-luck/)
- Locke, J. (1689). *Second Treatise of Government*, cap. II, § 13. [Project Gutenberg](https://www.gutenberg.org/ebooks/7370)
- Løgstrup, K. E. (2020 [1956]). *The Ethical Demand*. Trad. de B. Rabjerg y R. Stern. Oxford University Press.
- Madison, J. (1788). *The Federalist*, n.º 51. [Project Gutenberg](https://www.gutenberg.org/ebooks/1404)
- Marcus, R. B. (1980). «Moral Dilemmas and Consistency». *The Journal of Philosophy* 77: 121–136.
- McIntyre, A. (2023). «Doctrine of Double Effect». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/double-effect/)
- Mill, J. S. (1859). *On Liberty*, cap. 3. Citado según Dworkin (2020), «Paternalism», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/paternalism/)
- Mill, J. S. (1863). *Utilitarianism*, cap. 1. 7.ª ed., Londres, Longmans, Green, and Co., 1879. [Project Gutenberg](https://www.gutenberg.org/ebooks/11224)
- Montesquieu, C.-L. de Secondat (1748). *De l'esprit des lois*, libro XI, cap. 4. Citado según Bok (2014), «Baron de Montesquieu, Charles-Louis de Secondat», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/montesquieu/)
- Moore, M. (2024). «Causation in the Law». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/causation-law/)
- Nagel, T. (1979). «Moral Luck». En *Mortal Questions*. Cambridge University Press. Citado según Nelkin (2025), «Moral Luck», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/moral-luck/)
- Nelkin, D. K. (2025). «Moral Luck». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/moral-luck/)
- Norcross, A. (1997). «Comparing Harms: Headaches and Human Lives». *Philosophy & Public Affairs* 26 (2): 135–167.
- Nozick, R. (1974). *Anarchy, State, and Utopia*. Nueva York: Basic Books. Citado según Wenar (2025), «Rights», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/rights/)
- Parfit, D. (1984). *Reasons and Persons*. Oxford: Clarendon Press.
- Plantinga y Mackie, según la *Internet Encyclopedia of Philosophy*: [«The Logical Problem of Evil»](https://iep.utm.edu/evil-log/).
- Rawls, J. (1993). *Political Liberalism*. Nueva York: Columbia University Press. Citado según Wenar (2025), «John Rawls», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/rawls/)
- Ripstein, A. (2026 [2022]). «Theories of the Common Law of Torts». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/tort-theories/)
- Rundle, K. (2026 [2016]). «The Rule of Law». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/rule-of-law/)
- Scanlon, T. M. (1998). *What We Owe to Each Other*. Harvard University Press.
- Scheffler, S. (1997). «Relationships and Responsibilities». *Philosophy & Public Affairs* 26: 189–209. Citado según Jeske (2026), «Special Obligations», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/special-obligations/)
- Sen, A. (1970). «The Impossibility of a Paretian Liberal». *Journal of Political Economy* 78 (1): 152–157. Citado según List (2022), «Social Choice Theory», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/social-choice/)
- Sen, A. (1971). «Choice Functions and Revealed Preference». *Review of Economic Studies* 38: 307–317.
- Sidgwick, H. (1907). *The Methods of Ethics*, 7.ª ed., libro III, cap. XI. [Project Gutenberg](https://www.gutenberg.org/ebooks/46743)
- Singer, P. (1972). «Famine, Affluence, and Morality». *Philosophy & Public Affairs* 1: 229–243.
- Smiley, M. (2022). «Collective Responsibility». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/collective-responsibility/)
- Steiner, H. (1994). *An Essay on Rights*. Oxford: Blackwell. Citado según Wenar (2025), «Rights», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/rights/)
- Street, S. (2006). «A Darwinian Dilemma for Realist Theories of Value». *Philosophical Studies* 127 (1): 109–166. [DOI 10.1007/s11098-005-1726-6](https://doi.org/10.1007/s11098-005-1726-6)
- Temkin, L. S. (1996). «A Continuum Argument for Intransitivity». *Philosophy & Public Affairs* 25: 175–210.
- Urmson, J. O. (1958). «Saints and Heroes». En A. I. Melden (ed.), *Essays in Moral Philosophy*. University of Washington Press.
- Voorhoeve, A. (2014). «How Should We Aggregate Competing Claims?». *Ethics* 125 (1): 64–87.
- Wenar, L. (2025 [2008]). «John Rawls». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/rawls/)
- Williams, B. (1965). «Ethical Consistency». *Proceedings of the Aristotelian Society*, vol. supl. 39: 103–124. Citado según McConnell (2022), «Moral Dilemmas», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/moral-dilemmas/)
- Williams, B. (1976). «Moral Luck». *Proceedings of the Aristotelian Society*, vol. supl. 50: 115–135. Citado según Nelkin (2025), «Moral Luck», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/moral-luck/)
- Williams, B. (1981). «Persons, Character and Morality». En *Moral Luck*. Cambridge University Press. Citado según Jollimore (2026), «Impartiality», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/impartiality/)

Cada tratado de [`versiones/`](versiones/README.md) cita el resto de sus fuentes, con las citas literales cotejadas.
