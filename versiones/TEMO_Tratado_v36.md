# TEMO v0.36 · El amor como propuesta de valor: alcance y límites

¿Qué aporta incorporar el amor a la TEMO como propuesta explícita, qué distingue el amor selectivo del universal y dónde siguen mandando los límites de justicia? **El amor no se deduce de la lógica: negarlo como hecho o como valor no produce contradicción, así que entra como propuesta explícita de valor y motivación, no en el núcleo lógico. Dentro de esa propuesta, el cuidado mutuo logra algo que las normas frías no conseguían solas: estabiliza sin fuerza el acuerdo óptimo de la v0.35 y mueve a ayudar con coste propio más allá del deber. Sin embargo, el cuidado unilateral sin límites expone a la explotación, y el amor selectivo viola el anonimato y puede perjudicar o ignorar a terceros no amados. Por eso la TEMO adopta como ideal el amor universal (cuidado práctico hacia toda conciencia) subordinado a la justicia (N3–N4): incluso amar sinceramente no da derecho a imponer «el bien» por la fuerza, no desempata choques simétricos y, bajo «deber implica poder», sólo puede exigirse el cuidado voluntario, nunca un sentimiento involuntario.** [Demostraciones en Lean](../lean/TEMO_v36.lean)

La [v0.35](TEMO_Tratado_v35.md) se conserva íntegra.

## 1. El problema

Tras la [v0.33](TEMO_Tratado_v33.md) y la [v0.34](TEMO_Tratado_v34.md) quedó probado que el núcleo lógico fija límites de autoridad pero admite la moral vacía: para tener contenido moral hace falta al menos una propuesta explícita. Y tras la [v0.35](TEMO_Tratado_v35.md) quedó probado que, incluso cuando un pacto libre (N4) mejora a ambas partes frente al equilibrio egoísta, ese pacto se deshace si falta un vínculo o cuidado mutuo.

Ante esto se propuso incorporar el **amor** a la TEMO como propuesta explícita de valor y orientación de la voluntad. Siguiendo el método del proyecto, esta versión separa las dos lecturas principales —**amor selectivo** hacia personas concretas y **amor universal** hacia toda conciencia—, comprueba en Lean qué consigue cada una y fija los límites donde la justicia (N2–N4) y el núcleo lógico siguen siendo indispensables.

## 2. Qué aporta el cuidado: cooperación estable y ayuda más allá del deber

**Modelo.** Se retoma el perfil entrometido de la [v0.35](TEMO_Tratado_v35.md) sobre `Bool × Bool`, donde el pacto óptimo `(false, false)` era inestable porque cada parte ganaba rompiéndolo sola (`3 > 2`). Bajo cuidado mutuo (`valorCuidadoMutuo`), cada persona valora por igual su propio bienestar y el de la otra. Bajo cuidado unilateral (`prefCuidadoUnilateral`), sólo Ana cuida de Bruno mientras Bruno conserva sus preferencias entrometidas. Para la ayuda con coste propio se modela cualquier situación con coste `c > 0` y ganancia ajena `g > c`.

**Resultado.**

- **Cuidado mutuo:** `(false, false)` pasa a ser el **único** equilibrio de Nash, es óptimo de Pareto y queda sin superar en `mejorMinimo` de la [v0.35](TEMO_Tratado_v35.md). El cuidado mutuo disuelve el choque de Sen y estabiliza el acuerdo óptimo sin fuerza ni vigilancia.
- **Cuidado unilateral:** si sólo Ana cuida de Bruno y Bruno sigue egoísta, el único equilibrio es `(false, true)`, donde Bruno obtiene su pago máximo (`3`) y Ana cae a su pago mínimo (`0`).
- **Ayuda más allá del deber ([v0.22](TEMO_Tratado_v22.md)):** con cualquier coste propio `c > 0` menor que la ganancia ajena `g`, ayudar empeora el pago propio —de modo que «no desperdiciar» no obliga—, pero quien valora el bien del otro como fin propio elige ayudar voluntariamente.

[Alcance del cuidado](../lean/TEMO_v36/Cuidado.lean)

**Lectura.** El cuidado actúa sobre la voluntad donde el mero conocimiento no llegaba ([v0.6](TEMO_Tratado_v06.md)): como formuló Harry Frankfurt (1999, citado según Helm 2021), el amor «is neither affective nor cognitive. It is volitional» —orienta la voluntad a querer el bien del otro por sí mismo—. Esa orientación resuelve el problema de estabilidad del acuerdo de la [v0.35](TEMO_Tratado_v35.md) cuando es recíproca, pero el resultado sobre el cuidado unilateral advierte de un coste real: amar sin reciprocidad ni límites defensivos (N3, N5) deja al que cuida expuesto a la explotación.

## 3. Amor selectivo frente a amor universal

**Modelo.** Se comparan repartos de bienestar `u : Bool → Nat` para Bruno (`true`) y Carla (`false`). El amor selectivo hacia Bruno (`valSelectivo true`) atiende únicamente al bienestar de Bruno; el amor universal (`valUniversal`) pondera por igual el bienestar de ambos. Se aplica la noción de anonimato por permutación de personas de la [v0.34](TEMO_Tratado_v34.md).

**Resultado.**

- **Parcialidad ante terceros:** el amor selectivo hacia Bruno prefiere `(2, 0)` a `(1, 4)` (un punto más para el amado a costa de cuatro menos para Carla) y es indiferente a mejorar sólo a Carla (`(1, 5)` no supera a `(1, 0)`): quien nadie ama queda desprotegido.
- **Fallo de anonimato:** el amor selectivo hacia una persona concreta cambia de veredicto al intercambiar Bruno y Carla.
- **Amor universal:** prefiere `(1, 4)` a `(2, 0)`, elige ayudar a Carla sola (`(1, 5)` frente a `(1, 0)`) y es estrictamente anónimo ante cualquier permutación de personas (`valUniversal_perm`).
- **Empates simétricos:** ante `(2, 0)` frente a `(0, 2)`, el amor universal empata y no decide quién recibe el bien por sí solo.

[Selectivo frente a universal](../lean/TEMO_v36/Parcialidad.lean)

**Lectura.** El contraste responde a la tensión clásica señalada por Bernard Williams (1981, citado según Jollimore 2026) entre los vínculos personales («ground projects») y la imparcialidad moral. El amor real suele ser selectivo; si decantara solo la balanza moral, chocaría con N2 y dejaría indefensos a los desconocidos. El amor universal, en cambio, cumple el anonimato e incluye a toda conciencia, pero paga el precio exacto de la [v0.34](TEMO_Tratado_v34.md): cuando dos seres amados están en situación simétrica, el amor no desempata y hacen falta reglas de justicia (acuerdo, precedencia o turno).

## 4. Límites del amor: anti-paternalismo, poder y lógica

**Modelo.** Se somete el amor a tres pruebas del núcleo ampliado de la [v0.33](TEMO_Tratado_v33.md) y la [v0.34](TEMO_Tratado_v34.md):

1. **Paternalismo enfrentado (`tituloPaternalista`):** Ana y Bruno aman a Carla, pero sostienen opiniones contrarias sobre qué es mejor para ella y pretenden imponérselo «por su propio bien».
2. **Sentimiento involuntario frente a amor práctico (`ActoAmor`, `cumpleAfecto`):** el agente puede elegir actuar con cuidado (`actuar`) o no hacerlo (`noActuar`), pero no puede fabricar a voluntad el sentimiento de afecto (`sentir` no se cumple en ningún mundo).
3. **Moral vacía:** la moral sin ningún deber de amor ni cuidado ([v0.34](TEMO_Tratado_v34.md)).

**Resultado.**

- **Anti-paternalismo:** el título paternalista está enfrentado y no puede dar autoridad por sí solo en una moral coherente; con la regla sin oposición y la premisa puente de la [v0.34](TEMO_Tratado_v34.md), Carla no debe obedecer y ni Ana ni Bruno tienen permiso de forzarla «por su bien».
- **Amor práctico frente a inclinación:** bajo «deber implica poder» ([v0.34](TEMO_Tratado_v34.md)), nadie puede tener el deber de sentir afecto cuando ese sentimiento no está en su poder; en cambio, sí existe una moral composible y coherente que manda actuar con cuidado.
- **No deducción lógica:** la moral vacía sigue siendo coherente y composible sin incluir ningún deber de amor ni cuidado.

[Límites del amor](../lean/TEMO_v36/Limites.lean)

**Lectura.** Los tres límites protegen la propuesta de excesos frecuentes. Primero, el amor —incluso sincero y universal— no autoriza el paternalismo: como escribió John Stuart Mill en *On Liberty* (1859, citado según Dworkin 2020), «…a man’s mode of laying out his own existence is best not because it is the best in itself, but because it is his own mode…». Segundo, la distinción entre sentimiento y acción coincide literalmente con la de Kant en la *Grundlegung* (AA IV, 399): «Denn Liebe als Neigung kann nicht geboten werden, aber Wohlthun aus Pflicht selbst… ist praktische und nicht pathologische Liebe, die im Willen liegt und nicht im Hange der Empfindung…; jene aber allein kann geboten werden» (el amor como inclinación no puede mandarse; sólo el amor práctico, que reside en la voluntad, puede mandarse). Tercero, el amor no entra en el núcleo lógico: negarlo sigue siendo lógicamente posible.

## 5. Propuesta adoptada: amor universal delimitado por justicia

**Modelo.** Cada opción (`Opcion`) especifica si exige forzar sin consentimiento (`fuerza`) y el bienestar resultante para Bruno y Carla. Una opción es justa (`justa`) si no recurre a la fuerza sin consentimiento (N3–N4). La regla `elegible` selecciona, entre las opciones justas del menú, las que maximizan el cuidado universal (`valUniversal`).

**Resultado.**

- Entre imponer sin consentimiento con mayor suma `(fuerza = true, (5, 5))` y acordar voluntariamente con menor suma `(fuerza = false, (1, 2))`, **sólo la opción justa es elegible**: la justicia bloquea la imposición aunque el fin sea bueno.
- Entre dos ayudas justas sin fuerza, `(1, 4)` vence a `(2, 0)` y la selección es anónima al intercambiar Bruno y Carla.
- En la cooperación libre de la [v0.35](TEMO_Tratado_v35.md), el cuidado mutuo hace estable el acuerdo óptimo `(false, false)` sin recurrir a la fuerza.

[Propuesta integrada](../lean/TEMO_v36/Propuesta.lean)

**Lectura.** El resultado muestra que la propuesta adoptada es consistente y no vacía: combina la fuerza motivadora del cuidado universal con la primacía de los límites de justicia de la TEMO. Como resumía la tesis condensada de la [v0.4](TEMO_Tratado_v04.md#tesis-condensada), el bien (y aquí el amor universal) orienta la voluntad; la justicia delimita los medios.

## 6. Enumeraciones

`TEMO_pruebas_v36.py` comprueba los modelos finitos por enumeración con la biblioteca estándar de Python. [Enumeraciones](TEMO_pruebas_v36.py)

- **Cuidado y cooperación.** De 16 combinaciones de peso del cuidado mutuo en el dilema de la [v0.35](TEMO_Tratado_v35.md), en 4 (cuando ambos valoran al otro al menos tanto como a sí mismos) el pacto óptimo es el único equilibrio sin fuerza; en 2 el cuidado unilateral deja a Ana explotada con pago 0, y en 1 el equilibrio sigue siendo el desperdicio. En 25 casos de ayuda con coste positivo, «no desperdiciar» no obliga en ninguno y el cuidado mueve a ayudar en 10.
- **Selectivo frente a universal.** De 256 comparaciones de repartos entre Bruno y Carla (valores de 0 a 3), el amor selectivo hacia Bruno elige contra el mayor bien universal en 11, es indiferente a mejorar sólo a Carla en 24 y viola el anonimato en 60. El amor universal es anónimo en las 256 y empata en los 12 choques simétricos.
- **Límites y propuesta.** De 27 morales coherentes sobre Carla, 0 admiten el paternalismo enfrentado. Sobre sentir frente a actuar, de 9 morales coherentes, 6 cumplen «deber implica poder» (ninguna manda sentir afecto involuntario) y 2 son composibles y mandan actuar con cuidado. En 63 menús no vacíos, «amor universal bajo justicia» jamás elige imponer por la fuerza, da opción elegible anónima en los 56 menús con alguna opción justa y queda vacío en los 7 formados sólo por imposiciones.

## 7. Qué cambia en la TEMO

**Adopción explícita de una propuesta de valor y motivación.** Nada se borra ni se traslada indebidamente al núcleo lógico:

- La TEMO incorpora el **amor universal práctico** (orientar voluntariamente la acción hacia el cuidado del bienestar de toda conciencia) como **propuesta explícita de valor y motivación**, colocada junto a N1 y N2 y **subordinada a los límites de justicia (N3–N4)** y al núcleo lógico de la [v0.33](TEMO_Tratado_v33.md)–[v0.34](TEMO_Tratado_v34.md).
- El **amor selectivo** (vínculos particulares) se reconoce como hecho afectivo valioso, pero sometido a los límites de imparcialidad frente a terceros y no sometimiento del amado.
- Queda formalizado que esta propuesta aporta estabilidad a la cooperación voluntaria ([v0.35](TEMO_Tratado_v35.md)) y motiva la ayuda más allá del deber ([v0.22](TEMO_Tratado_v22.md)), pero sigue siendo revisable porque negarla no genera contradicción lógica.

**Lo que queda abierto.** Siguen abiertos las decisiones colectivas sin unanimidad (regla de mayoría y teorema de Arrow), la distinción formal entre daño, intención, error previsible y responsabilidad, y cómo articular de forma justa los vínculos particulares legítimos con la imparcialidad hacia terceros sin recurrir a una suma numérica universal.

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) y las filas añadidas de la v0.10 a la [v0.35](TEMO_Tratado_v35.md#8-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Amor universal práctico como orientación voluntaria hacia el bien de toda conciencia, bajo los límites de justicia (N3–N4) | Propuesta normativa explícita | [v0.36](../lean/TEMO_v36/Propuesta.lean) | Retirarlo es lógicamente coherente (moral vacía); adoptarlo estabiliza el acuerdo de la v0.35 si es mutuo y motiva ayuda más allá del deber, sin autorizar paternalismo. [`alcance_del_cuidado`](../lean/TEMO_v36/Cuidado.lean), [`amor_bajo_justicia`](../lean/TEMO_v36/Propuesta.lean) |
| Reciprocidad o defensa limitada junto al cuidado | Condición práctica | [v0.36](../lean/TEMO_v36/Cuidado.lean) | Con cuidado unilateral frente a un agente egoísta, el equilibrio único deja explotado a quien cuida. [`alcance_del_cuidado`](../lean/TEMO_v36/Cuidado.lean) |
| Distinción entre amor selectivo (vínculo parcial) y amor universal (anónimo) | Distinción conceptual | [v0.36](../lean/TEMO_v36/Parcialidad.lean) | El amor selectivo viola el anonimato y puede perjudicar o ignorar a terceros; el universal es anónimo pero empata en choques simétricos. [`selectivo_y_universal`](../lean/TEMO_v36/Parcialidad.lean) |
| Distinción entre afecto involuntario y cuidado práctico voluntario | Supuesto descriptivo y de Kant (AA IV, 399) | [v0.36](../lean/TEMO_v36/Limites.lean) | Bajo «deber implica poder», el afecto involuntario no puede exigirse como deber; el cuidado práctico sí. [`limites_del_amor`](../lean/TEMO_v36/Limites.lean) |

## 9. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| Cuidado como orientación de la voluntad (v0.36) | Frankfurt (1999), según Helm (2021) | El amor volitivo orienta la voluntad hacia el bien del otro por sí mismo; la v0.36 muestra cómo estabiliza acuerdos (v0.35) y motiva más allá del deber (v0.22). |
| Amor selectivo frente a imparcialidad (v0.36) | Williams (1981), según Jollimore (2026) | Separa el vínculo particular del cuidado universal anónimo, mostrando los costes de parcialidad ante terceros y el empate simétrico del amor universal. |
| Amor práctico frente a inclinación (v0.36) | Kant (1785), *Grundlegung*, AA IV 399 | Coteja en Lean con «deber implica poder» (v0.34) que sólo el cuidado voluntario (amor práctico) puede exigirse, no el afecto involuntario. |
| Anti-paternalismo (v0.36) | Mill (1859), *On Liberty*, cap. 3, según Dworkin (2020) | Confirma desde el núcleo de la v0.33–v0.34 que amar a alguien no da autoridad para imponerle «su bien» contra su voluntad (N3–N4). |

## 10. Balance

La v0.36 incorpora el amor a la TEMO sin confundir propuesta con deducción lógica. Separa el amor selectivo del universal y el afecto involuntario del cuidado práctico, prueba que el cuidado mutuo estabiliza sin fuerza el acuerdo de la v0.35 y mueve a ayudar más allá del deber, y fija con rigor sus límites: el cuidado unilateral puede ser explotado, el selectivo perjudica a terceros, el universal no desempata choques simétricos y ningún amor autoriza a forzar al amado.

## Fuentes

- Dworkin, G. (2020). «Paternalism». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 9 de septiembre de 2020. [Entrada](https://plato.stanford.edu/entries/paternalism/)
- Frankfurt, H. (1999). «Autonomy, Necessity, and Love». En *Necessity, Volition, and Love*, pp. 129–141. Cambridge University Press. Citado según Helm.
- Helm, B. (2021). «Love». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 1 de septiembre de 2021. [Entrada](https://plato.stanford.edu/entries/love/)
- Jollimore, T. (2026). «Impartiality». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 17 de septiembre de 2026. [Entrada](https://plato.stanford.edu/entries/impartiality/)
- Kant, I. (1785). *Grundlegung zur Metaphysik der Sitten*, sección primera. Akademie-Ausgabe IV, 399. [korpora.org](https://korpora.org/kant/aa04/399.html)
- Mill, J. S. (1859). *On Liberty*, capítulo 3. Citado según Dworkin.
- Williams, B. (1981). «Persons, Character and Morality». En *Moral Luck*. Cambridge University Press. Citado según Jollimore.
