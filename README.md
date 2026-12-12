# Lo objetivo y lo subjetivo en la moral · Estudio comprobable (TEMO)

**v0.44** · **Español** · [Català](README.ca.md) · [English](README.en.md) · [中文](README.zh.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [日本語](README.ja.md)

Este proyecto es un **estudio formal y comprobable de la ética**: muestra **qué principios se contradicen solos**, **qué actuaciones se sostienen una vez elegidas unas premisas claras** y **dónde cae la frontera —y dónde se solapan— lo objetivo y lo subjetivo en la moral**. Avanza por entregas revisables, con cada demostración comprobada por ordenador en Lean 4 y cada modelo finito repasado caso por caso en Python. *(La sigla TEMO conserva el nombre original del proyecto, Teoría Existencial de la Moral Objetiva; los archivos mantienen «Tratado» por continuidad.)* La [síntesis](TEMO_Tratado.md) reúne todo en detalle y las [versiones](versiones/README.md) guardan cada entrega.

## Qué examina la TEMO

El punto de partida es la experiencia consciente: poder sentir, vivir sin sufrir en vano, elegir el propio rumbo y conservar la integridad. Aquí no se reducen todas las personas ni todos los bienes a un solo número: que algo beneficie a la mayoría, que alguien lo necesite o que sepa más no le da por sí solo derecho a mandar sobre otro.

Sobre esa base se proponen cinco normas revisables (N1 a N5):

- tener en cuenta el sufrimiento y el bienestar;
- tratar casos iguales sin privilegios por nombre;
- no someter a nadie sin justificación independiente;
- exigir acuerdos libres, informados y que respeten a terceros;
- permitir la defensa limitada.

No se presentan como verdades demostradas, sino como premisas a prueba. La [v0.33](versiones/TEMO_Tratado_v33.md) y la [v0.34](versiones/TEMO_Tratado_v34.md) separan qué parte no puede negarse sin contradicción (los límites básicos de la autoridad) y qué parte sigue siendo propuesta.

Visto en conjunto —y comprobado como un solo sistema en la [v0.42](versiones/TEMO_Tratado_v42.md)—, el mapa queda dividido en tres zonas:

- **Zona objetiva:** lo que no depende del gusto de nadie: la lógica, los límites que impiden mandatos contradictorios o imposibles ([v0.33](versiones/TEMO_Tratado_v33.md), [v0.34](versiones/TEMO_Tratado_v34.md)), y las consecuencias inevitables de cooperar, descentralizar, repartir riesgos, vigilar el poder, separar lo privado de los cargos comunes o usar precios ante escasez cambiante ([v0.35](versiones/TEMO_Tratado_v35.md)–[v0.44](versiones/TEMO_Tratado_v44.md)).
- **Zona de solapamiento:** cosas que nacen de sujetos o acuerdos humanos pero pasan a ser hechos o ataduras reales: el sufrimiento y el bienestar, las promesas, la confianza, los vínculos nacidos de aceptación o dependencia creada, la prudencia con lo que cada uno sabe, los fondos de actividad y la vigilancia ejercida por los afectados ([v0.22](versiones/TEMO_Tratado_v22.md), [v0.24](versiones/TEMO_Tratado_v24.md), [v0.25](versiones/TEMO_Tratado_v25.md), [v0.32](versiones/TEMO_Tratado_v32.md), [v0.38](versiones/TEMO_Tratado_v38.md)–[v0.41](versiones/TEMO_Tratado_v41.md)).
- **Zona subjetiva:** donde la lógica no manda ni debe entrar: los proyectos de vida propios, a quién elegir querer y cuidar con los propios medios sin dañar a terceros, la generosidad por encima del deber y el compromiso inicial con las normas con contenido ([v0.22](versiones/TEMO_Tratado_v22.md), [v0.36](versiones/TEMO_Tratado_v36.md), [v0.41](versiones/TEMO_Tratado_v41.md)).

El método no busca dar la razón a la teoría a cualquier precio, sino descubrir en qué condiciones funciona y dónde se rompe al retirar cada premisa.

## Principales resultados

- **Qué fija la lógica sola — y dónde se detiene.** Reconocer que otro sufre no obliga por sí solo a evitarlo: pasar de tus razones a las ajenas exige siempre una premisa más ([v0.6](versiones/TEMO_Tratado_v06.md), [v0.7](versiones/TEMO_Tratado_v07.md), [v0.9](versiones/TEMO_Tratado_v09.md)). Una moral coherente no puede mandar a alguien hacer algo y lo contrario, ni mandar cosas imposibles o que dos personas no puedan cumplir a la vez (como cruzar simultáneamente un puente estrecho); por eso poder, necesitar, saber más o elegir un mal menor no dan autoridad por sí solos. Sin embargo, la lógica sola siempre deja caber una moral sin ningún deber: para prohibir forzar o fijar qué es bueno hace falta añadir premisas explícitas ([v0.33](versiones/TEMO_Tratado_v33.md), [v0.34](versiones/TEMO_Tratado_v34.md)). Lo mismo ocurre con Dios y los valores últimos: ni la existencia de Dios ni su imposibilidad están demostradas, y las primeras premisas no salen de deducir ([v0.27](versiones/TEMO_Tratado_v27.md)–[v0.32](versiones/TEMO_Tratado_v32.md)).
- **Saber, intuir, comparar daños y ayudar sin certezas.** Sin reducir vidas a números, sostener que ninguna cantidad de molestias leves supera una muerte obliga a aceptar un salto entre gravedades o a que la decisión cambie según qué opciones haya en la mesa ([v0.10](versiones/TEMO_Tratado_v10.md)–[v0.16](versiones/TEMO_Tratado_v16.md)). Ningún experimento prueba si otro ser siente, así que la precaución es la regla segura más estrecha ([v0.18](versiones/TEMO_Tratado_v18.md)); y una intuición sólo vale como señal si acierta más donde algo es verdad, no por mera costumbre ([v0.26](versiones/TEMO_Tratado_v26.md)). Toda la verdad nunca es peor que mentir a quien decide, aunque un dato suelto entre ideas falsas puede empeorar su elección ([v0.20](versiones/TEMO_Tratado_v20.md), [v0.29](versiones/TEMO_Tratado_v29.md)). Además, lo mejor de verdad no siempre obliga: con diez mineros atrapados sin saber en qué pozo están, lo debido es una opción que se sabe que no es la mejor; y para exigir sacar a un niño de un estanque sin exigir lanzarse sobre una granada hace falta fijar un umbral de coste ([v0.19](versiones/TEMO_Tratado_v19.md), [v0.22](versiones/TEMO_Tratado_v22.md), [v0.23](versiones/TEMO_Tratado_v23.md)).
- **Libertad, acuerdos, cuidado y vínculos cercanos.** Si dos personas se entrometen en la vida del otro, proteger su esfera privada choca con evitar desperdicios; basta que una sea tolerante —o un acuerdo libre con compromiso— para salir del choque ([v0.35](versiones/TEMO_Tratado_v35.md)). Un pacto sin fuerza ni engaño puede seguir siendo injusto si perjudica a terceros, como un cártel ([v0.17](versiones/TEMO_Tratado_v17.md)). Lo que uno sólo acepta ante sí mismo puede soltarlo; atan de verdad las promesas aceptadas ante otro y la dependencia que uno crea con sus actos ([v0.24](versiones/TEMO_Tratado_v24.md), [v0.25](versiones/TEMO_Tratado_v25.md)). El cuidado mutuo estabiliza la cooperación sin usar fuerza, pero ningún amor autoriza a imponer «su bien» a otro ni obliga a sentir afecto a la fuerza ([v0.36](versiones/TEMO_Tratado_v36.md)). Cuidar primero de los tuyos encaja con reglas iguales para todos si usas tu propio tiempo y medios sin dañar a nadie; en cambio, favorecer a un cercano desde un cargo o fondo común frente a alguien con más mérito es favoritismo injusto (nepotismo) y obliga a apartarse del caso ([v0.41](versiones/TEMO_Tratado_v41.md)).
- **Daño, culpa, reparación y accidentes sin culpa.** El precio de mercado ayuda a medir daños en cosas sustituibles, pero falla si ignora el **daño moral** (que exige reconocimiento, no sólo dinero), si tasa lesiones según ingresos o si pone un precio finito a la muerte; ante una muerte irreparable no cabe exigir lo imposible, pero sí mitigar y reconocer. Juntar lo que uno controlaba con el daño ocurrido por azar lleva a contradicción: separar **culpa** (agravada por la previsibilidad) y **deber de reparar** (atado al daño real) lo resuelve. Usar el daño como medio queda prohibido; un daño colateral previsto sólo cabe si es inevitable y proporcionado, y sigue pidiendo reparación ([v0.38](versiones/TEMO_Tratado_v38.md)). En un accidente imprevisible grande hay dos inocentes: repartirlo sólo entre ellos arruina al menos a uno, mientras que un fondo entre quienes comparten esa actividad cubre el golpe sin arruinar a nadie ni cobrar a desconocidos. Ese fondo debe cubrir sólo lo imprevisible (si cubre imprudencias, premia el descuido) y, si un culpable no puede pagar, adelantar la reparación a la víctima sin perdonar la deuda ni sustituir el reconocimiento moral ([v0.39](versiones/TEMO_Tratado_v39.md)).
- **Decisiones en grupo y control de quien arbitra.** Sin unanimidad, exigir veto privilegia no cambiar nada y votar por mayoría puede entrar en bucles donde manda quien elige el orden. Decidir en local gana en asuntos propios y aprovecha lo que se sabe de cerca, pero falla sola ante daños a vecinos (como contaminar un río) y minorías sin salida; combinar autonomía local con un suelo común mínimo supera a ambos extremos ([v0.37](versiones/TEMO_Tratado_v37.md)). Vigilar sólo de arriba abajo deja siempre una cima sin vigilante: hace falta vigilancia recíproca y que quien arbitra responda bajo la misma regla que los demás. Los contrapesos frenan el abuso en solitario, pero sólo añadir transparencia y poder ciudadano de revocación evita que los vigilantes pacten en secreto —recordando que apilar burocracia sin tope acaba costando más que la corrupción evitada ([v0.40](versiones/TEMO_Tratado_v40.md)).
- **Todo comprobado a la vez.** Los siete pilares anteriores conviven sin contradicción en un único modelo no vacío y sin sacrificar a nadie por la suma del grupo. Ningún pilar sobra (retirar cualquiera rompe alguna prueba) y caben varias sociedades igual de válidas que difieren legítimamente en umbrales o acuerdos, dejando separadas la zona objetiva, la de solapamiento y la subjetiva ([v0.42](versiones/TEMO_Tratado_v42.md)).
- **Dependencia inicial, interdependencia y otras tradiciones.** Sometido a objeciones de la filosofía china, budista y africana, el estudio muestra dónde se queda corto un enfoque puramente contractual: nadie nace firmando contratos (hace falta reciprocidad diferida entre generaciones, pero sin obediencia ciega que dañe a terceros); quienes sienten pero no pueden cooperar ni pactar necesitan protección pasiva basada en su sufrimiento sin imponerles deberes; en bienes interdependientes, pequeños actos «inofensivos» por separado colapsan juntos el sistema y exigen cuotas sostenibles; y el cuidado gradual acotado por justicia converge con el debate de hace 2.500 años entre Mozi y Mencio ([v0.43](versiones/TEMO_Tratado_v43.md)).
- **Cálculo económico, dinero y sus límites.** Con reglas justas y en bienes materiales, perder capacidad de cálculo económico aumenta la incertidumbre y el desperdicio, y hace peor el mundo para quienes quieren evitar escasez y sufrimiento innecesarios. En bienes sustituibles con escasez cambiante, los precios desperdician menos que cualquier plan fijo (si la escasez no varía, la ventaja desaparece), aunque declarar peor un mundo sin dinero exige explicitar esa premisa de valor (N1). Además, el precio aislado tiene tres cegueras —colapsa bienes comunes, sirve igual al abuso que al bienestar e ignora a seres sintientes sin dinero— y corrompe la imparcialidad, la ley y la dignidad si se ponen en venta cargos públicos, impunidad o vidas humanas ([v0.44](versiones/TEMO_Tratado_v44.md)).

## Qué no se afirma

- **La TEMO no queda demostrada como verdad absoluta.** Cada teorema vale bajo sus premisas, y cada auditoría dice cuáles son y qué pasa al quitarlas.
- **No se reclama originalidad para cada idea.** Casi todas vienen de filósofos conocidos; lo propio del proyecto es comprobarlas juntas con ordenador y con las premisas a la vista.
- **Muchos modelos son pequeños y esquemáticos**, pensados para aislar cada tensión (salvo los teoremas generales).
- **Sesgo de origen en las fuentes.** La mayor parte de las entregas (v0.4 a v0.42) parten sobre todo de bibliografía europea y anglosajona; a partir de la [v0.43](versiones/TEMO_Tratado_v43.md) se incorporan pruebas directas desde tradiciones china, budista y africana, pero el estudio sigue abierto a crítica desde otras culturas.

## Comprobación

- **Lean 4:** 524 teoremas en Lean 4.19.0 (con Mathlib fijada en una versión concreta), sin `sorry` ni axiomas propios; como mucho dependen de los axiomas lógicos estándar de Lean (`propext`, `Classical.choice` y `Quot.sound`). [`lean/TEMO.lean`](lean/TEMO.lean) reúne los 115 resultados principales.
- **Python:** 41 programas (sólo biblioteca estándar) que repasan los modelos finitos caso por caso.
- **Registro:** la última comprobación ejecutó 88 órdenes sin ningún error y está en el [registro](versiones/TEMO_resultados_v44.txt).

Para repetirla, con [elan](https://lean-lang.org/install/manual/) instalado:

```bash
lake exe cache get Mathlib.Logic.Equiv.Basic Mathlib.Order.Bounds.Basic Mathlib.Data.Finset.Card
lake build
./verificar.sh
```

## Estructura

- [`TEMO_Tratado.md`](TEMO_Tratado.md): síntesis completa en lenguaje claro.
- [`versiones/`](versiones/README.md): desarrollo, auditoría, pruebas y registro de cada entrega (de la v0.4 a la v0.44) y el historial.
- [`lean/`](lean/TEMO.lean): módulos por versión y archivo común `TEMO.lean`.
- [`verificar.sh`](verificar.sh): compila y comprueba todo.

## Licencia y autoría

Los textos están bajo [CC BY 4.0](LICENSE-CC-BY-4.0.txt). El código (Lean, Python y scripts) está bajo [Apache 2.0](LICENSE). Las citas de otros autores no quedan cubiertas por estas licencias.

Investigación de Miquel Rodríguez Gámez (`ooMike1`), construida sobre la obra de los autores citados y desarrollada en diálogo con asistentes de IA. Lean comprueba las demostraciones; las premisas y la lectura de los autores quedan a juicio del lector.

## Fuentes principales

- Anderson, E. (1993). *Values in Ethics and Economics*. Cambridge, MA: Harvard University Press. Citado según Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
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
- Fraser, C. (2024 [2002]). «Mohism». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/mohism/)
- Gibbard, A. (1974). «A Pareto-Consistent Libertarian Claim». *Journal of Economic Theory* 7 (4): 388–410.
- Good, I. J. (1967). «On the Principle of Total Evidence». *The British Journal for the Philosophy of Science* 17 (4): 319–321. [DOI 10.1093/bjps/17.4.319](https://doi.org/10.1093/bjps/17.4.319)
- Goodman, C. (2024 [2010]). «Ethics in Indian and Tibetan Buddhism». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/ethics-indian-buddhism/)
- Gyekye, K. (2010). «African Ethics». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/african-ethics/)
- Hansson, S. O. y Grüne-Yanoff, T. (2022). «Preferences». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/preferences/)
- Harris, J. (1985). *The Value of Life: An Introduction to Medical Ethics*. Londres: Routledge.
- Hart, H. L. A. y Honoré, T. (1985 [1959]). *Causation in the Law*, 2.ª ed. Oxford University Press. Citado según Moore (2024), «Causation in the Law», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/causation-law/)
- Hayek, F. A. (1945). «The Use of Knowledge in Society». *American Economic Review* 35 (4): 519–530. Citado según Schmidtz y Boettke (2025), «Friedrich Hayek», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/friedrich-hayek/)
- Herzog, L. (2025 [2013]). «Markets». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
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
- Mises, L. v. (1949). *Human Action: A Treatise on Economics*. New Haven: Yale University Press. Citado según Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
- Mongin, P. (2006). «Value Judgments and Value Neutrality in Economics». *Economica* 73: 257–286. Citado según Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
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
- Sandel, M. J. (2012). *What Money Can't Buy: The Moral Limits of Markets*. Nueva York: Farrar Straus Giroux. Citado según Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
- Satz, D. (2010). *Why Some Things Should Not Be for Sale: The Moral Limits of Markets*. Oxford: Oxford University Press. Citado según Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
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
- Van Norden, B. (2024 [2004]). «Mencius». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/mencius/)
- Voorhoeve, A. (2014). «How Should We Aggregate Competing Claims?». *Ethics* 125 (1): 64–87.
- Wenar, L. (2025 [2008]). «John Rawls». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/rawls/)
- Williams, B. (1965). «Ethical Consistency». *Proceedings of the Aristotelian Society*, vol. supl. 39: 103–124. Citado según McConnell (2022), «Moral Dilemmas», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/moral-dilemmas/)
- Williams, B. (1976). «Moral Luck». *Proceedings of the Aristotelian Society*, vol. supl. 50: 115–135. Citado según Nelkin (2025), «Moral Luck», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/moral-luck/)
- Williams, B. (1981). «Persons, Character and Morality». En *Moral Luck*. Cambridge University Press. Citado según Jollimore (2026), «Impartiality», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/impartiality/)

Cada tratado de [`versiones/`](versiones/README.md) cita el resto de sus fuentes, con las citas literales cotejadas.
