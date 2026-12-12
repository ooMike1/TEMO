# Estudio v0.14 · ¿Cuánto pesa una muerte?

¿Pesa igual cualquier muerte, o pesa según el futuro que quita? **Si pesa según el futuro que quita, la muerte no puede formar una clase aparte que impida sumar.** Dos muertes que quitan casi el mismo futuro sólo se distinguen por un pequeño paso. Negar ese paso es casi tan difícil como negar que dos muertes son peores que una. Lean prueba que, con transitividad, una clase que impide sumar contiene todas las muertes o ninguna. Si las contiene todas, contiene también cualquier daño que, para quien lo sufre, sea más grave que la muerte más corta. Y bastantes daños de ésos superan a cualquier muerte. La clase de la v0.11 y la compensación de la v0.12 sólo se conservan si la pretensión de seguir vivo no se mide por el futuro que se pierde. John Harris da una razón para no medirla así: la voluntad de seguir viviendo es la misma en quien espera vivir mucho y en quien espera vivir poco. Esa razón tiene un coste. O una muerte muy corta pesa más que cualquier número de daños pasajeros más graves, o hace falta un límite inferior, y los pequeños pasos lo impiden. [Demostraciones en Lean](../lean/Estudio_v14.lean)

La [v0.11](estudio_v11.md) y la [v0.12](estudio_v12.md) se conservan íntegras. Esta versión examina el supuesto del que dependían ambas: que toda muerte es más grave que cualquier daño pasajero.

## 1. El problema

La v0.11 mostró que una clase sólo impide sumar si está separada: ningún daño de la clase baja puede ser más grave que uno de la alta. En su ejemplo, la mayor clase separada era la muerte. Advirtió también el coste: si la gravedad de una muerte depende del futuro que quita, hay muertes menos graves que algunos daños pasajeros. [La mayor clase separada](../lean/Estudio_v11/Clase.lean)

La v0.12 fundó la clase en la compensación. La muerte no admite compensación, y la clase exige que un daño más grave nunca sea más fácil de compensar. Si una muerte fuera menos grave que un daño que sí puede compensarse, esa condición fallaría. [Reparación](../lean/Estudio_v12/Reparacion.lean)

Las dos versiones dependen, por tanto, de un mismo supuesto. Esta versión pregunta si el estudio puede sostenerlo.

## 2. Posponer, no evitar

Epicuro sostuvo que la muerte no es nada para nosotros. Todo bien y todo mal están en la sensación, y cuando llega la muerte ya no hay nadie que sienta. Thomas Nagel respondió que la muerte es un mal por lo que quita, no por lo que se siente. Es la respuesta de la *privación*: morir es malo para quien muere en la medida en que le priva de la vida que habría tenido.

La concepción del bien del estudio lleva a la misma respuesta. Toda vida acaba, de modo que un rescate no evita la muerte: la pospone. Si la muerte fuera mala sólo por el final que supone, rescatar a alguien no le daría nada, porque el final llegaría igual. Lo que da un rescate es futuro, es decir, más continuidad de la experiencia consciente, que el estudio cuenta como un bien. Por eso una muerte pesa, al menos, por el futuro que quita.

Lo confirma el juicio de quien sufre el daño, que es el que el estudio usa para comparar gravedades. Hay quien prefiere vivir algo menos antes que pasar un tiempo de dolor insoportable, como ocurre en algunas decisiones al final de la vida. Para esa persona, esa muerte es menos grave que ese dolor.

Jeff McMahan propone una variante. El mal de una muerte depende de cuánto le importa a la víctima, en ese momento, su propio futuro, y eso varía con la unidad psicológica entre su vida presente y la futura. También en esta variante la muerte pesa por grados.

**Premisa.** *Privación*: una muerte que quita más futuro es más grave. Las muertes se ordenan por el futuro que quitan, de unidad en unidad, desde la más corta que se considere. La unidad puede ser tan pequeña como se quiera. Sólo se compara qué muerte quita más, no cuánto más. [Muerte](../lean/Estudio_v14/Muerte.lean)

## 3. El puente de las muertes

Alastair Norcross construyó una sucesión de daños distintos: una muerte, mutilaciones, fracturas, esguinces y dolores de cabeza leves. Quien quería conservar la relevancia podía negar alguno de esos pasos. La privación da una sucesión dentro de un mismo daño.

**Premisa.** *Pasos entre muertes*: para cualquier número de muertes que quitan una unidad más de futuro, bastantes muertes que quitan una unidad menos son peores. Es difícil de negar, porque entre esas dos muertes sólo hay una unidad de diferencia, y la unidad puede ser un día o un minuto. [Muerte](../lean/Estudio_v14/Muerte.lean)

**Resultado.** Con transitividad y gravedad, los pasos entre muertes tienden un puente. Una muerte, y cualquier daño más grave que ella, supera en número suficiente a cualquier número de muertes que quitan más futuro. Lean lo prueba con el argumento de los pequeños pasos de la v0.10, aplicado a la sucesión de las muertes. [El puente de las muertes](../lean/Estudio_v14/Muerte.lean)

**Lectura.** Basta un daño pasajero más grave que la muerte más corta para que, en número suficiente, supere a cualquier muerte, también a la que quita decenios. El argumento no mide intensidades ni suma. Sólo usa juicios de orden entre vecinos y la transitividad.

## 4. Todas las muertes o ninguna

**Resultado.** Con transitividad, gravedad, privación y pasos entre muertes, si una clase que impide sumar contiene una muerte, las contiene todas. Contiene las más cortas por los pasos entre muertes, y las más largas porque son más graves. [La clase contiene todas las muertes](../lean/Estudio_v14/Muerte.lean)

**Resultado.** Alcance exacto. Supongamos una gravedad transitiva y la privación. Hay un régimen con número, gravedad, transitividad, pasos entre muertes y relevancia de clase exactamente cuando las clases están separadas y la clase alta contiene todas las muertes o ninguna. El régimen decide primero la clase y, dentro de cada clase, primero el número. Es un modelo para probar la equivalencia, no una propuesta. [Alcance de la clase con muertes](../lean/Estudio_v14/Muerte.lean)

**Resultado.** En las mismas condiciones, si cada daño es una de las muertes consideradas o es más grave que alguna de ellas, una clase que impide sumar y contiene una muerte lo contiene todo. No deja ningún daño en la clase baja. [Sin unidad mínima](../lean/Estudio_v14/Muerte.lean)

**Lectura.** La v0.11 proponía sacar de la clase alta las muertes menos graves que algún daño pasajero. Los pasos entre muertes lo impiden, porque entre la última muerte excluida y la primera incluida sólo hay una unidad. La clase no puede encogerse. Tiene que crecer hasta incluir todo daño más grave que la muerte más corta, y dentro de ella bastantes de esos daños superan a cualquier muerte. Cuanto más pequeña es la unidad, menos daños quedan fuera. Si se cuentan muertes que sólo quitan un instante, puede no quedar ninguno.

## 5. El ejemplo

**Ejemplo.** Hay una molestia, un dolor intenso pasajero y muertes que quitan 1, 2, 3… unidades de futuro. Para quien los sufre, la molestia es menos grave que perder una unidad. El dolor intenso es más grave que perder una unidad, pero menos que perder dos. Así pesan las muertes si pesan por el futuro que quitan. Lean prueba cinco cosas. [El ejemplo de la privación](../lean/Estudio_v14/Ejemplo.lean)

- Sin pasos entre muertes, la clase de las muertes que quitan dos unidades o más admite un régimen con relevancia de clase. Es el arreglo de la v0.11.
- Con pasos entre muertes, esa clase no admite ningún régimen.
- Con pasos, sí lo admite la clase de todo lo que es al menos tan grave como la muerte más corta. Incluye el dolor intenso y deja fuera la molestia.
- En todo régimen con pasos, bastantes dolores intensos superan a cualquier muerte.
- Si el dolor intenso puede compensarse con los medios de la v0.12, ningún régimen cumple a la vez la gravedad y la compensación.

**Contraste.** Supongamos ahora que toda muerte es más grave que cualquier daño pasajero. Entonces la clase de lo que es al menos tan grave como la muerte más corta son exactamente las muertes. Admite un régimen con pasos entre muertes en el que ningún número de dolores intensos supera a una muerte, y la compensación de la v0.12 vuelve a ser posible. [El ejemplo de la interrupción](../lean/Estudio_v14/Ejemplo.lean)

Python recorre las 128 clases posibles sobre siete daños, con cinco muertes, en una ventana de 35 cargas. El régimen que decide primero la clase y luego el número cumple las cinco premisas exactamente cuando las clases están separadas y la alta contiene todas las muertes o ninguna. Si la muerte pesa por el futuro que quita, las dos clases válidas que contienen muertes incluyen el dolor intenso. Si toda muerte pesa más que lo pasajero, hay tres, y una deja fuera el dolor. En los cuatro límites posibles entre muertes, la clase queda separada y el régimen sólo falla en los pasos. Con una suma de niveles, el número de dolores intensos que supera a una muerte crece con el futuro que quita: es 1 para la muerte de una unidad y 8 para la de diez. En 182 repartos de medios, la monotonía de la v0.12 falla, si la muerte pesa por el futuro, en cuanto el dolor intenso puede compensarse. [Enumeración independiente](pruebas_v14.py)

## 6. Qué queda de la v0.11, la v0.12 y la v0.13

**La clase.** Si la muerte pesa por el futuro que quita, la clase de la v0.11 no puede ser la muerte. Si contiene alguna muerte, tiene que incluir el dolor intenso del ejemplo y cualquier otro daño más grave que la muerte más corta. La relevancia de clase sólo protege entonces a las muertes de los daños que no son más graves que ninguna de ellas. Si la unidad es pequeña, apenas hay daños así.

**La compensación.** La muerte no admite compensación. Si un daño que sí la admite es más grave que la muerte más corta, falla la monotonía, y ningún régimen cumple la gravedad y la compensación. Una salida sería aplicar la gravedad sólo a lo que queda sin compensar, como hizo la v0.13 al comparar planes. Esta salida no se ha formalizado. Además, con ella la compensación sólo impide sumar hasta donde llegan los medios, como ya mostró la v0.12, y más allá decide el puente de las muertes. [Alcance de la reparación](../lean/Estudio_v12/Reparacion.lean)

**Quién paga.** Las conclusiones de la [v0.13](estudio_v13.md) no cambian, pero sólo tienen objeto si la compensación se conserva.

## 7. Dos maneras de pesar una muerte

**Por el futuro que quita.** Es la lectura que siguen la concepción del bien del estudio y el juicio de quien sufre el daño. Su coste es perder la clase como salida. Al estudio le quedan entonces las otras dos salidas de la [v0.10](estudio_v10.md). Puede aceptar, como Norcross, que bastantes daños menores superan a una muerte. O puede renunciar a la transitividad, como Voorhoeve y Temkin, y aceptar que la elección dependa del menú. [Trilema](../lean/Estudio_v10/Gravedad.lean)

**Por la voluntad de seguir viviendo.** Harris sostiene que el tiempo que le queda a cada persona que quiere seguir viviendo vale lo mismo, dure lo que dure. Lo injusto es frustrar ese deseo, y lo es igual en quien espera vivir mucho que en quien espera vivir poco. El estudio podría apoyar esta lectura en la autonomía, no en la cantidad de continuidad. Toda muerte de quien quiere seguir viviendo sería de la misma clase. El contraste del ejemplo muestra que así se conservan la clase y la compensación.

Esta lectura tiene un coste en cada extremo.

- *Sin un límite inferior apreciable,* la muerte que quita sólo un poco de tiempo valorado pesa más que cualquier número de dolores intensos. Pesa más aunque quien sufriera los dos daños juzgara más grave el dolor. La pretensión ante los demás deja de seguir la gravedad para quien sufre, y la premisa de gravedad tendría que aplicarse a la pretensión. El propio Harris sólo excluye el tiempo tan breve que la persona no lo valora. Ese límite no plantea problemas, porque perder un tiempo que no se valora no es un daño.
- *Con un límite más alto,* la clase contiene unas muertes y no otras, y el alcance exacto lo prohíbe si se aceptan los pasos entre muertes. [Alcance de la clase con muertes](../lean/Estudio_v14/Muerte.lean)

Harris examina también el argumento de la *vida completa*. Según ese argumento, quien muere antes de una edad razonable, por ejemplo setenta años, sufre una injusticia mayor. Harris le objeta que las razones para fijar el umbral en esa edad sirven igual para fijarlo en cualquier otra. La objeción tiene la forma de un resultado de la v0.10: las premisas exigen un escalón, pero no dicen dónde está. [El escalón puede estar en cualquier nivel](../lean/Estudio_v10/Gravedad.lean)

**Lo que no cambia.** Estos resultados dicen qué carga es peor en un rescate. No dan permiso para imponer a nadie un daño para evitar otro, y quien lo sufre puede negarse. Asumir un mal menor no da derecho a imponerlo. [Necesidad y veto](../lean/Estudio_v06/Justicia.lean)

## 8. Supuestos nuevos

El registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas de la [v0.10](estudio_v10.md#9-supuestos-nuevos), la [v0.11](estudio_v11.md#7-supuestos-nuevos), la [v0.12](estudio_v12.md#8-supuestos-nuevos) y la [v0.13](estudio_v13.md#7-supuestos-nuevos) siguen vigentes. Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Una muerte pesa al menos por el futuro de experiencia consciente que quita | Premisa normativa propuesta | [v0.14](estudio_v14.md) | En el ejemplo, bastantes dolores intensos superan a cualquier muerte y ningún régimen cumple la gravedad y la compensación. [`el_ejemplo_de_la_privacion`](../lean/Estudio_v14/Ejemplo.lean) |
| Privación: una muerte que quita más futuro es más grave | Premisa examinada | [v0.14](../lean/Estudio_v14/Muerte.lean) | Con pasos entre muertes, una clase que contiene una muerte las contiene todas. [`la_clase_contiene_todas_las_muertes`](../lean/Estudio_v14/Muerte.lean) |
| Pasos entre muertes | Premisa examinada | [v0.14](../lean/Estudio_v14/Muerte.lean) | Con transitividad y gravedad, una muerte, y todo daño más grave que ella, supera en número suficiente a las que quitan más. [`el_puente_de_las_muertes`](../lean/Estudio_v14/Muerte.lean) |
| Las muertes se ordenan de unidad en unidad desde la más corta considerada | Elección de representación | [v0.14](../lean/Estudio_v14/Muerte.lean) | Si cada daño es una muerte considerada o más grave que alguna, la clase lo contiene todo. [`sin_unidad_minima`](../lean/Estudio_v14/Muerte.lean) |
| Toda muerte es más grave que cualquier daño pasajero | Supuesto de la v0.11 y la v0.12, examinado | [v0.11](estudio_v11.md) | Si un daño pasajero es más grave que la muerte más corta, toda clase con pasos que contiene muertes tiene que incluirlo. [`alcance_de_la_clase_con_muertes`](../lean/Estudio_v14/Muerte.lean) |
| La pretensión de seguir vivo no depende del futuro que se pierde | Hipótesis alternativa (Harris) | [v0.14](estudio_v14.md) | Conserva la clase y la compensación. [`el_ejemplo_de_la_interrupcion`](../lean/Estudio_v14/Ejemplo.lean) Con un límite inferior entre las muertes y pasos, no hay régimen. [`alcance_de_la_clase_con_muertes`](../lean/Estudio_v14/Muerte.lean) |
| Aplicar la gravedad sólo a lo que queda sin compensar | Hipótesis no formalizada | [v0.14](estudio_v14.md) | — |

## 9. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Posponer, no evitar (v0.14) | Epicuro, *Carta a Meneceo*; Nagel 1970 | Epicuro niega que la muerte sea un mal para quien muere. Nagel la considera un mal por lo que quita. La v0.14 llega a la privación desde la concepción del bien del estudio: un rescate sólo pospone la muerte. |
| El puente de las muertes (v0.14) | Norcross 1997 | Norcross usa una sucesión de daños distintos. La privación da una sucesión dentro de la propia muerte, cuyos pasos son más difíciles de negar. |
| Todas las muertes o ninguna (v0.14) | McMahan 2002 | En su teoría, el mal de una muerte depende de la unidad psicológica de la víctima con su futuro. También admite grados, y el resultado vale igual para ella. |
| Voluntad de seguir viviendo (v0.14) | Harris 1985 | Harris iguala el valor del tiempo que le queda a cada persona que quiere seguir viviendo. Critica el umbral de la vida completa porque las razones para fijarlo en una edad sirven para cualquier otra. La v0.14 muestra que su lectura conserva la clase y qué cuesta. |

## 10. Balance

La aportación principal es mostrar que la clase de las versiones v0.11 a v0.13 depende de cómo pese la muerte. Si pesa por el futuro que quita, como sugieren la concepción del bien del estudio y el juicio de quien sufre, los pasos entre muertes impiden que la muerte forme una clase aparte. La clase contiene todas las muertes o ninguna. Si las contiene, contiene también los daños pasajeros más graves que la muerte más corta. Entonces al estudio le quedan las otras dos salidas de la v0.10. Si la pretensión de seguir vivo se mide por la voluntad de vivir, la clase y la compensación se conservan. A cambio, el estudio tiene que separar la pretensión de la gravedad para quien sufre, y una muerte muy corta pasa a pesar más que cualquier número de daños pasajeros más graves. El estudio mantiene ambas lecturas como hipótesis alternativas.

Quedan abiertos elegir entre las dos lecturas, decidir si es aceptable que la elección dependa del menú, las cargas mixtas y el caso de quienes no están asegurados. También siguen abiertos los puntos pendientes de las versiones anteriores.

## Fuentes

- Epicuro. *Carta a Meneceo*, en Diógenes Laercio, *Vidas de los filósofos ilustres*, libro X. Exposición en Luper, S., «Death», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/death/)
- Nagel, T. (1970). «Death». *Noûs* 4 (1): 73–80. [JSTOR](https://www.jstor.org/stable/2214297)
- Norcross, A. (1997). «Comparing Harms: Headaches and Human Lives». *Philosophy & Public Affairs* 26 (2): 135–167. [Texto](https://spot.colorado.edu/~norcross/Comparingharms.pdf)
- McMahan, J. (2002). *The Ethics of Killing: Problems at the Margins of Life*. Nueva York: Oxford University Press. [Reseña de M. Lacewing](https://ndpr.nd.edu/news/the-ethics-of-killing-problems-at-the-margins-of-life/)
- Harris, J. (1985). *The Value of Life: An Introduction to Medical Ethics*. Londres: Routledge, pp. 87–102. Reimpreso en Kuhse, H., Schüklenk, U. y Singer, P. (eds.), *Bioethics: An Anthology*, 3.ª ed., Wiley-Blackwell, 2016. [Ficha de la editorial](https://www.routledge.com/The-Value-of-Life-An-Introduction-to-Medical-Ethics/Harris/p/book/9780415040327)
