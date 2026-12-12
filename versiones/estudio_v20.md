# Estudio v0.20 · ¿Transmitir lo sabido hace más probable el bien que el mal?

¿Hace más probable el bien que el mal transmitir lo que se sabe? **Depende de para qué sirve el saber y de quién lo recibe. El saber sirve al fin de quien lo tiene: acerca al bien a quien lo quiere y al daño a quien quiere dañar. Un saber que no sirve para dañar mejora las cosas en cuanto lo recibe alguien que quiere el bien. Uno de doble uso sólo lo aprueba la vía personal si no lo recibe nadie que quiera dañar, y como la voluntad no se ve, ninguna regla basada en lo que se ve lo consigue. La suma lo aprueba si el bien de quienes lo usan bien supera el daño de los demás.** Para quien la oye, toda la verdad nunca es peor que una mentira ni que el silencio, y una mentira puede llevarle a cualquier opción: mentir es decidir por él. Pero una verdad suelta, entre creencias falsas, puede empeorar la elección de quien quiere el bien, y la verdad dicha a un agresor puede dañar a su víctima. [Demostraciones en Lean](../lean/Estudio_v20.lean)

La [v0.19](estudio_v19.md) se conserva íntegra. Esta versión examina una tesis propuesta durante la revisión.

## 1. El problema

Durante la revisión se propuso esta tesis: la conciencia hace posible el bien, pero también el mal, así que es condición necesaria del bien; y el bien puede maximizarse frente al mal transmitiendo lo que se sabe, si se admite que la verdad es mejor que la mentira.

La primera parte es definicional en la Estudio. El bien es siempre bien para alguien: la [v0.15](estudio_v15.md) concluyó que la conciencia sólo vale a través de quienes la tienen, y la vía personal de la v0.19 sólo compara la vida de cada ser consigo misma. En los modelos, cada valor es el nivel de alguien. Sin conciencia no hay bien ni mal. Como también es condición necesaria del mal, de ella no se sigue que más conciencia sea mejor (v0.19).

La segunda parte contiene tres preguntas. ¿Acerca al bien saber más? ¿Es mejor la verdad que la mentira? ¿Hace más probable el bien transmitir lo sabido a muchos? Además, maximizar el bien frente al mal exige restar el mal de unos al bien de otros, y eso es sumar entre personas. La v0.19 mostró adónde lleva la suma. Aquí se examina junto a la vía personal, como hipótesis alternativa.

## 2. El saber y la voluntad

**Modelo.** Quien elige tiene varias opciones. De cada una cree un efecto sobre otro, y cada una tiene un efecto real: positivo si es un bien para el otro y negativo si es un daño. Su fin puntúa los efectos. Quien quiere el bien prefiere el efecto mayor; quien quiere dañar, el menor. Elige una opción que, según lo que cree, ninguna otra supera para su fin. Saberlo todo es creer de cada opción su efecto real. [Saber](../lean/Estudio_v20/Saber.lean)

**Resultado.** Con toda la verdad, nadie elige algo peor para su fin que otra opción disponible, ni que lo que habría elegido sin saber. Para el otro, eso es un bien si quien elige quiere el bien, y un daño si quiere dañar. Un médico que no sabe que la paciente enferma si él no se lava las manos la daña por error; sabiéndolo, no. Un envenenador que confunde el azúcar con el veneno no daña, por error; sabiéndolo, daña. [El saber sirve a quien lo tiene](../lean/Estudio_v20/Saber.lean)

**Lectura.** El resultado es casi definicional: elegir con toda la verdad es elegir lo mejor para el propio fin. Lo que muestra es que el saber no tiene una dirección propia, sino que toma la de la voluntad que lo usa. Los dos casos tienen precedentes históricos. En 1847, Ignaz Semmelweis exigió a los médicos y estudiantes que se desinfectaran las manos con cal clorada, y, según el Science History Institute, la mortalidad de su sala bajó del 18,27 % al 1,27 % en 1848. Fritz Haber consiguió fijar el nitrógeno del aire para obtener amoníaco, lo que permitió fabricar abonos en masa. Desarrolló también un arma nueva, el gas venenoso, empezando por el cloro, y supervisó su primer uso en el frente occidental, en Ypres, en 1915.

Saber qué es lo mejor tampoco hace quererlo. Sócrates lo negó en el *Protágoras*: según él, nadie que sepa o crea que hay otra conducta posible y mejor sigue con la que lleva. La [v0.7](estudio_v07.md) dio un modelo coherente de lo contrario: un testigo sabe que avisar es mejor y decide pasar de largo. [Omisión informada](../lean/Estudio_v07/Auxilio.lean) Si saber lo mejor bastara para quererlo, transmitir el saber moral cambiaría las voluntades. El estudio no lo supone, y el modelo deja fijas las voluntades.

## 3. Una verdad suelta

**Resultado.** Quien quiere el bien cree que la opción A hará 10 y la B, 8. En realidad, A hace 5 y B daña 10. Con lo que cree, elige A. Si sólo se le dice la verdad sobre A, elige B, porque sigue creyendo que B hará 8. Con toda la verdad vuelve a elegir A. Una verdad suelta, entre creencias falsas, empeora la elección de quien quiere el bien. [Una verdad suelta puede empeorar](../lean/Estudio_v20/Saber.lean)

**Lectura.** Parece contradecir un resultado clásico. I. J. Good probó en 1967 que quien maximiza la utilidad esperada siempre busca la información que no cuesta nada: su valor esperado nunca es negativo. Pero su teorema supone que quien la recibe actualiza sus probabilidades con la regla bayesiana de condicionalización. Aquí quien elige tiene certezas falsas, y la verdad corrige sólo una de ellas. La [v0.6](estudio_v06.md) probó una versión sin probabilidades. Si la información es honesta, se sabe cómo se relaciona con la anterior y el plan se juzga por lo que garantiza, una información más fina nunca obliga a garantizar menos. [Información gratuita](../lean/Estudio_v06/Prudencia.lean)

Por eso transmitir bien no es sólo decir verdades, sino decir también cuánto se sabe. Una verdad suelta sólo puede empeorar la elección si queda otra creencia falsa, tenida por cierta. La [v0.18](estudio_v18.md) mostró que dar por cierto lo que nadie ha refutado acepta a la vez una afirmación y su contraria cuando la experiencia no decide. [Lo no refutado admite contrarios](../lean/Estudio_v18/Saber.lean)

## 4. La mentira

**Modelo.** Quien habla cambia lo que cree quien escucha. Decir la verdad es hacerle creer el efecto real de cada opción; callar, dejarle lo que ya creía; mentir, hacerle creer otra cosa. [Mentira](../lean/Estudio_v20/Mentira.lean)

**Resultado.** Si el fin de quien escucha distingue entre dos efectos, para cada una de sus opciones hay una mentira con la que la elige, y sólo a ella. Con toda la verdad, en cambio, nunca acaba en algo peor para su fin que aquello a lo que una mentira le llevaría. Si a quien escucha le da igual el efecto, ninguna mentira reduce lo que puede elegir (sección 8). [La mentira decide por el otro](../lean/Estudio_v20/Mentira.lean)

**Lectura.** Mentir es decidir por el otro: quien miente escoge la opción, y quien escucha sólo cree escogerla. Por eso, para quien la oye, toda la verdad nunca es peor que una mentira, sea cual sea su fin. La tesis de la revisión no necesita suponerlo: se sigue del modelo. Entre callar y mentir no hay un orden general, porque depende de lo que ya creía quien escucha. Esto da una razón a la condición de información de la [N4](estudio_v06.md): un acuerdo obtenido con una mentira es la elección de quien miente. La autonomía, que en el estudio forma parte del bien, exige elegir con lo que es verdad.

## 5. La verdad al agresor

**Resultado.** Un agresor busca a su víctima. Si la busca en casa, la encuentra; si la busca en el mercado, no. Con la verdad, la encuentra. Con una mentira que la sitúa en el mercado, no. Con el silencio, puede encontrarla o no. Frente a la verdad, la mentira es mejor para la víctima y no es peor para nadie, si lo que pierde el agresor es la ocasión de dañar y no su nivel de vida. [La verdad al agresor](../lean/Estudio_v20/Mentira.lean)

**Lectura.** Es el caso que discutió Kant en 1797: alguien pregunta dónde está un amigo nuestro para matarlo. Kant sostuvo que mentir siempre está mal. W. D. Ross admitió mentir cuando el beneficio supera claramente al coste, como para impedir que un asesino mate a un amigo. La vía personal coincide aquí con Ross. El estudio lo lee como defensa de un tercero: la mentira no quita al agresor ningún bien, sino un medio para dañar, y la justicia limita los medios. La premisa que lo permite es que la ocasión de dañar no cuenta como un bien de quien la pierde. Si contara, la vía personal no aprobaría la mentira, porque el agresor perdería. En general, toda la verdad nunca es peor que una mentira para el fin de quien la oye; para los demás, sólo si ese fin es bueno.

## 6. Transmitir a muchos

**Modelo.** Cada receptor de un saber quiere el bien o quiere dañar, y con lo que sabe afecta a una persona distinta. Con el saber, quien quiere el bien le da un bien g, y quien quiere dañar le quita h; sin él, nada cambia para ella. Un saber con h = 0 no sirve para dañar más de lo que ya se podía. Con h mayor que 0 es de doble uso. [Difusión](../lean/Estudio_v20/Difusion.lean)

**Resultado.** La vía personal aprueba transmitir un saber que no sirve para dañar si lo recibe alguien que quiere el bien. Uno de doble uso sólo lo aprueba si no lo recibe nadie que quiera dañar. La suma aprueba transmitirlo si g por el número de receptores que quieren el bien supera a h por el número de los que quieren dañar. [El saldo depende de quién lo recibe](../lean/Estudio_v20/Difusion.lean)

**Probabilidad.** Supongamos que cada receptor quiere el bien con probabilidad 3/4, sin depender de los demás, y que el daño de un mal uso dobla el bien de un buen uso. La probabilidad de que la vía personal apruebe publicar un saber de doble uso pasa de 0,75 con un receptor a 0,06 con diez, y con sesenta es prácticamente nula. La de un saber que no sirve para dañar pasa de 0,75 a prácticamente 1. La suma aprueba el de doble uso con probabilidad 0,75, 0,78 y 0,91. Si cada receptor quiere el bien con probabilidad 1/2, la de la suma baja de 0,50 a prácticamente 0 (sección 8).

**Lectura.** Condorcet, en el *Bosquejo* que se publicó en 1795, se propuso mostrar «by what ties nature has indissolubly united the advancement of knowledge with the progress of liberty, virtue, and respect for the natural rights of man». La cita es de la traducción inglesa de 1802. En traducción propia: con qué lazos ha unido la naturaleza de manera indisoluble el avance del conocimiento con el progreso de la libertad, de la virtud y del respeto a los derechos naturales del hombre. Rousseau había sostenido lo contrario en su *Discurso sobre las ciencias y las artes*. La Academia de Dijon preguntaba si su desarrollo había mejorado o corrompido las costumbres, y él respondió que corroe la virtud cívica y el carácter moral.

El modelo no decide entre los dos, porque deja fijas las voluntades, y ellos discuten precisamente si el saber las cambia. Muestra qué decide mientras no las cambie. Para la suma, la proporción entre buenos y malos usos. Para la vía personal, si el saber sirve para dañar y quién lo recibe. En el ejemplo, cuanto más se difunde un saber de doble uso, más probable es que lo apruebe la suma y menos que lo apruebe la vía personal. La segunda tendencia es general: la vía personal necesita que todos los receptores quieran el bien.

## 7. La voluntad no se ve

**Resultado.** Supongamos que cada receptor que quiere el bien no se distingue, en nada de lo que se observa, de alguno que quiere dañar. Entonces, para un saber de doble uso, la vía personal no aprueba ninguna regla que decida a quién transmitirlo según lo que se ve: o el saber llega a alguien que daña, o no llega a nadie que haga bien. Publicar no distingue a nadie, y basta un lector que quiera dañar. La suma aprueba publicar según la proporción, como en la sección 6. Si lo que se ve separa las voluntades, dar el saber sólo a quien se ve que quiere el bien está aprobado. [La voluntad no se ve](../lean/Estudio_v20/Difusion.lean)

**Lectura.** Es el problema de la v0.18 en otro terreno. Allí ningún experimento decidía si otro siente; aquí, lo que se ve de alguien no decide qué quiere. La precaución de la v0.18 protegía a quien la experiencia no descartaba como alguien que siente. Aquí, su análoga sería no dar un saber de doble uso a nadie que la experiencia no descarte como alguien que quiere dañar. Si la voluntad no se ve, eso es no dárselo a nadie, y se pierde el bien que harían los demás.

El caso real más discutido es el de dos estudios que obtuvieron en laboratorio virus de la gripe aviar H5N1 transmisibles entre hurones. En diciembre de 2011, el comité asesor de bioseguridad de Estados Unidos (NSABB) recomendó publicarlos sin datos clave, por temor a que sirvieran al bioterrorismo. En marzo de 2012 recomendó por unanimidad publicar completo uno de ellos. Por 12 votos a 6, recomendó publicar los datos, los métodos y las conclusiones del otro. Según el comité, la información añadida cambió su cálculo de riesgos y beneficios. Es la respuesta de la suma: pesar los buenos usos contra los malos. La vía personal deja sin comparar publicar y callar, porque cada opción es peor que la otra para alguien.

## 8. Enumeraciones

Python recorre 16.275 problemas con hasta tres opciones y efectos de −2 a 2. Comprueba que saberlo todo nunca lleva a nadie a algo peor para su fin, y que eso es un bien para el otro si quien elige quiere el bien, y un daño si quiere dañar. Sin saber, quien quiere el bien puede acabar en algo peor para el otro en 10.500 problemas. Quien quiere dañar puede acabar, por error, en algo mejor para el otro en otros tantos. De las 38.500 maneras de corregir una sola creencia falsa, 662 empeoran con seguridad la elección de quien quiere el bien, y en todas queda otra creencia falsa. Corregirlas todas nunca la empeora.

En 4.400 casos con hasta cuatro opciones, Python construye la mentira que lleva a cada opción a quien quiere el bien y a quien quiere dañar, y comprueba que con toda la verdad no acaba en nada peor para su fin. Si a quien escucha le da igual el efecto, ninguna mentira reduce lo que puede elegir. Comprueba también el caso del agresor. En 1.524 casos con hasta seis receptores, comprueba las condiciones de la vía personal y de la suma para transmitir un saber.

Con dos señales posibles, hay 152 grupos de hasta cuatro receptores en los que cada uno que quiere el bien se ve igual que alguno que quiere dañar. En ellos, ninguna de las cuatro reglas posibles está aprobada para un saber de doble uso. En los 74 grupos en que lo que se ve separa las voluntades, dar el saber a quien se ve que quiere el bien está aprobado. Python calcula además, con fracciones exactas, las probabilidades de la sección 6. [Enumeración independiente](pruebas_v20.py)

## 9. Qué cambia en el estudio

**La tesis de la revisión.** Se conserva como hipótesis, con su alcance. Que la conciencia sea condición necesaria del bien es definicional. Transmitir lo sabido mejora las cosas sin más premisas cuando el saber no sirve para dañar y lo recibe alguien que quiere el bien. Con un saber de doble uso hace falta una premisa más: aceptar la suma, que compensa el daño de unos con el bien de otros, o saber quién lo recibe. Maximizar sólo tiene sentido con la suma.

**La verdad y la mentira.** Para quien la oye, toda la verdad nunca es peor que una mentira ni que el silencio, y esto da una razón a la condición de información de la N4. Para los demás depende del fin de quien la oye, y la mentira al agresor se lee como defensa de un tercero. Una verdad suelta puede empeorar una elección, así que transmitir bien incluye decir cuánto se sabe.

**El deber de transmitir.** La v0.7 mostró que saber algo y poder hacerlo no bastan para fundar un deber. La v0.20 añade que, con un saber de doble uso, un deber de contar siempre lo que se sabe chocaría con la protección de terceros. Un deber de no contarlo nunca dejaría sin el bien que harían quienes lo usan bien.

**Lo que queda abierto.** Si el saber cambia las voluntades, que es lo que discutían Condorcet y Rousseau. Cuánta responsabilidad tiene quien transmite un saber por el daño que hace quien lo recibe, para lo que hay que distinguir daño, error previsible, intención y responsabilidad. Y cómo decidir un caso de doble uso sin sumar.

## 10. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas que añadieron la [v0.10](estudio_v10.md#9-supuestos-nuevos), la [v0.11](estudio_v11.md#7-supuestos-nuevos), la [v0.12](estudio_v12.md#8-supuestos-nuevos), la [v0.13](estudio_v13.md#7-supuestos-nuevos), la [v0.14](estudio_v14.md#8-supuestos-nuevos), la [v0.15](estudio_v15.md#7-supuestos-nuevos), la [v0.16](estudio_v16.md#8-supuestos-nuevos), la [v0.17](estudio_v17.md#11-supuestos-nuevos), la [v0.18](estudio_v18.md#11-supuestos-nuevos) y la [v0.19](estudio_v19.md#10-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Cada opción tiene un efecto creído y uno real sobre otro; se elige una opción que, según lo que se cree, ninguna otra supera para el propio fin | Elección de representación | [v0.20](../lean/Estudio_v20/Saber.lean) | Con toda la verdad, la elección es la mejor para el propio fin; lo que sea para el otro depende del fin. [`el_saber_sirve_a_quien_lo_tiene`](../lean/Estudio_v20/Saber.lean) |
| Dos fines: querer el bien del otro o querer dañarlo; las voluntades no cambian con el saber | Supuesto descriptivo simplificador | [v0.20](../lean/Estudio_v20/Saber.lean) | Si a quien elige le da igual el efecto, ni la verdad ni la mentira cambian lo que puede elegir. Si el saber cambiara las voluntades, la proporción de la sección 6 dependería del saber. [`la_mentira_decide_por_el_otro`](../lean/Estudio_v20/Mentira.lean) |
| Las creencias pueden ser certezas falsas | Elección de representación | [v0.20](../lean/Estudio_v20/Saber.lean) | Con información honesta y planes juzgados por lo que garantizan, una información más fina nunca obliga a garantizar menos (v0.6). [`una_verdad_suelta_puede_empeorar`](../lean/Estudio_v20/Saber.lean) |
| Mentir es hacer creer a quien escucha un efecto distinto del real | Elección de representación | [v0.20](../lean/Estudio_v20/Mentira.lean) | Si el fin de quien escucha no distingue efectos, ninguna mentira decide por él. [`la_mentira_decide_por_el_otro`](../lean/Estudio_v20/Mentira.lean) |
| La ocasión de dañar no es un bien de quien la pierde | Premisa normativa propuesta | [v0.20](../lean/Estudio_v20/Mentira.lean) | Si lo fuera, la vía personal no aprobaría la mentira al agresor, porque él perdería. [`la_verdad_al_agresor`](../lean/Estudio_v20/Mentira.lean) |
| Cada receptor afecta a una persona distinta, con el mismo bien g o el mismo daño h | Elección de representación | [v0.20](../lean/Estudio_v20/Difusion.lean) | Con efectos distintos para cada receptor, la vía personal sigue pidiendo que alguien gane y nadie pierda; la suma compara totales. [`el_saldo_depende_de_quien_recibe`](../lean/Estudio_v20/Difusion.lean) |
| Saber que no sirve para dañar (h = 0) y saber de doble uso (h mayor que 0) | Distinción propuesta | [v0.20](../lean/Estudio_v20/Difusion.lean) | Sin ella, la vía personal sólo aprueba transmitir a grupos en que todos quieren el bien. [`el_saldo_depende_de_quien_recibe`](../lean/Estudio_v20/Difusion.lean) |
| Lo que se ve de cada receptor no separa las voluntades | Supuesto descriptivo | [v0.20](../lean/Estudio_v20/Difusion.lean) | Si las separa, dar el saber sólo a quien se ve que quiere el bien está aprobado. [`la_voluntad_no_se_ve`](../lean/Estudio_v20/Difusion.lean) |
| Transmitir lo sabido hace más probable el bien que el mal | Hipótesis propuesta en la revisión | [v0.20](estudio_v20.md) | Vale para el saber que no sirve para dañar. Para el de doble uso, depende de la proporción de buenos usos (suma) o exige saber quién lo recibe (vía personal). [`el_saldo_depende_de_quien_recibe`](../lean/Estudio_v20/Difusion.lean) |
| La verdad es mejor que la mentira | Hipótesis propuesta en la revisión | [v0.20](../lean/Estudio_v20/Mentira.lean) | Vale para el fin de quien la oye. Para los demás depende de ese fin. [`la_verdad_al_agresor`](../lean/Estudio_v20/Mentira.lean) |

## 11. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| El saber sirve a quien lo tiene (v0.20, v0.7) | Sócrates en el *Protágoras* | Sócrates niega que quien sabe o cree que hay algo mejor y posible siga haciendo lo peor. La v0.7 y la v0.20 dan modelos coherentes en que se sabe lo mejor y se elige lo peor, o se usa el saber para dañar. |
| Una verdad suelta (v0.20, v0.6) | Good 1967 | Good prueba que, si las creencias se actualizan por condicionalización, la información gratuita no tiene un valor esperado negativo. Una verdad suelta entre certezas falsas sí puede empeorar una elección. |
| La verdad al agresor (v0.20) | Kant 1797; Ross | Kant sostiene que mentir siempre está mal; Ross admite mentir para impedir que un asesino mate a un amigo. La vía personal coincide con Ross, y el estudio lee esa mentira como defensa de un tercero. |
| Transmitir a muchos (v0.20) | Condorcet 1795; Rousseau | Condorcet une el avance del conocimiento con el de la virtud; Rousseau sostiene que las ciencias y las artes corroen la virtud. La v0.20 muestra qué decide mientras el saber no cambie las voluntades. |
| La voluntad no se ve (v0.20, v0.18) | NSABB 2011–2012 | El comité recomendó primero publicar los estudios del H5N1 sin datos clave y después publicarlos con sus datos y métodos, al cambiar su cálculo de riesgos y beneficios. Es la respuesta de la suma; la vía personal deja el caso sin decidir. |

## 12. Balance

La aportación principal es separar el saber de la voluntad. El saber no inclina por sí mismo la balanza, porque sirve al fin de quien lo tiene. Toda la verdad evita siempre el mal que causa por error quien quiere el bien. La tesis de la revisión vale sin más premisas para el saber que no sirve para dañar. Para el de doble uso, hace falta sumar o saber quién lo recibe, y la voluntad no se ve. Para quien la oye, toda la verdad nunca es peor que una mentira, porque mentir es decidir por él; para los demás, no siempre.

Siguen abiertos si el saber cambia las voluntades, la responsabilidad de quien transmite y los puntos pendientes de las versiones anteriores.

## Fuentes

- Condorcet, J.-A.-N. de Caritat, marqués de (1795). *Esquisse d'un tableau historique des progrès de l'esprit humain*. Traducción inglesa de 1802: *Outlines of the Historical View of the Progress of the Human Mind*, introducción. [MacTutor, Universidad de St Andrews](https://mathshistory.st-andrews.ac.uk/Extras/Condorcet_esquisse/)
- Good, I. J. (1967). «On the Principle of Total Evidence». *The British Journal for the Philosophy of Science* 17(4): 319–321. [DOI](https://doi.org/10.1093/bjps/17.4.319)
- Kant, I. (1797). «Über ein vermeintes Recht aus Menschenliebe zu lügen».
- Platón. *Protágoras*, 358b–c.
- Rousseau, J.-J. (1751). *Discours sur les sciences et les arts*.
- Schnirring, L. (2012). «NSABB reverses recommendation on H5N1 studies». *CIDRAP News*, 30 de marzo. [Artículo](https://www.cidrap.umn.edu/cidrap/content/influenza/avianflu/news/mar3012nsabb.html)
- Science History Institute: [«Fritz Haber»](https://www.sciencehistory.org/education/scientific-biographies/fritz-haber/) e [«Ignaz Semmelweis»](https://www.sciencehistory.org/education/scientific-biographies/ignaz-semmelweis/).
- *Stanford Encyclopedia of Philosophy*: [«Decision Theory»](https://plato.stanford.edu/entries/decision-theory/), [«Jean Jacques Rousseau»](https://plato.stanford.edu/entries/rousseau/), [«Weakness of Will»](https://plato.stanford.edu/entries/weakness-will/) y [«William David Ross»](https://plato.stanford.edu/entries/william-david-ross/).
