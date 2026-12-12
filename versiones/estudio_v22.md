# Estudio v0.22 · ¿Obliga lo mejor?

¿Corresponde un deber a lo que es objetivamente mejor, si se actúa conforme a una ética coherente con lo que se sabe? **No sin una premisa más, y cada premisa candidata deja algo fuera. Lo mejor de verdad puede no saberse: con diez mineros atrapados en uno de dos pozos, lo debido es un acto que se sabe que no es el mejor. La premisa más modesta, no elegir lo que es peor para alguien y mejor para nadie, siempre puede cumplirse y obliga a ayudar cuando no cuesta nada. Pero no obliga a sacar del estanque a un niño que se ahoga si mojarse cuesta algo, ni decide qué hacer sin saber. La más fuerte, hacer lo que más suma, obliga a sacarlo, pero también a lanzarse sobre una granada para salvar a otros, y no deja nada por encima del deber. Una regla de clases, que obliga a evitar un daño de una clase más grave que lo que cuesta, obliga en el estanque y no en la granada, a costa del escalón de la v0.11. Ante la decisión de ayudar, las tres son la misma regla con clases distintas: elegir una es elegir dónde poner los escalones.** [Demostraciones en Lean](../lean/Estudio_v22.lean)

La [v0.21](estudio_v21.md) se conserva íntegra. Esta versión examina una tesis propuesta durante la revisión.

## 1. El problema

Durante la revisión se propuso esta tesis: si una opción es objetivamente mejor, y lo mejor es objetivamente bueno, le corresponde un deber, si se actúa conforme a una ética coherente con lo que se sabe.

El estudio ya separa la razón del deber. La N1 dice que el sufrimiento cuenta a favor de aliviarlo, no que obligue a hacerlo. La [v0.7](estudio_v07.md) concluyó que pasar de esa razón a un deber de ayudar «exige justificar su fuerza concluyente en el caso». Lo comprobó con un testigo que sabe que avisar es mejor: con los mismos hechos y el mismo juicio, la regla de permiso puede exigir el aviso o no exigirlo. [Omisión informada](../lean/Estudio_v07/Auxilio.lean) La coherencia con lo que se sabe no decide entre las dos reglas, porque las dos se aplican a lo mismo que se sabe.

Esta versión ensaya tres premisas que harían el paso. Hay además una dificultad previa. Sin una escala común entre personas, «objetivamente mejor» sólo está definido cuando una opción no es peor para nadie y es mejor para alguien, como en la vía personal de la [v0.19](estudio_v19.md), o si se admite la suma.

## 2. Lo mejor y lo que se sabe

**Modelo.** Diez mineros están atrapados en el pozo A o en el B, y no se sabe en cuál. Con los sacos que hay se puede tapar uno. Si se tapa aquel en el que están, se salvan todos; si se tapa el otro, el agua va a su pozo y se ahogan todos; si no se tapa ninguno, muere uno, el que está más abajo. [Mineros](../lean/Estudio_v22/Mineros.lean)

**Resultado.** No tapar ninguno no es lo mejor ni si están en A ni si están en B, y ningún acto es el mejor en los dos casos. Por lo que garantiza, lo mejor es no tapar ninguno, y sólo eso. Por la media, no tapar ninguno supera a tapar un pozo si y sólo si la probabilidad de que estén en A está entre 1/10 y 9/10. [Lo debido no es lo mejor](../lean/Estudio_v22/Mineros.lean)

**Lectura.** El caso es de Donald Regan, y lo difundió Derek Parfit. Niko Kolodny y John MacFarlane lo usaron en 2010. Dieron por obvio que, al deliberar, hay que concluir que no se debe tapar ningún pozo, y añadieron que también lo respalda quien decide por la media de lo esperado. Lo debido es aquí un acto que se sabe que no es el mejor. Un deber de hacer lo objetivamente mejor no podría seguirse sin saber dónde están los mineros, porque lo mejor depende de eso. Una ética coherente con lo que se sabe obliga, como mucho, a lo mejor según lo que se sabe.

Para decidirlo hace falta además un criterio para actuar sin saber: lo que cada acto garantiza, como en la [v0.6](estudio_v06.md), o la media. La media sólo respalda no tapar ninguno si la probabilidad está entre 1/10 y 9/10; fuera de ese margen, ya no lo prefiere. Python comprueba que, con otros números de mineros, no tapar ninguno gana en la media para alguna probabilidad si y sólo si salva a más de la mitad (sección 7).

## 3. No desperdiciar

**Modelo.** Cada opción da un nivel a quien elige y otro a una persona distinta. La regla de no desperdiciar prohíbe una opción si otra disponible no es peor para nadie y es mejor para alguien. Es la comparación de la vía personal de la v0.19 convertida en deber. Ayudar cuesta k a quien elige y da b al otro; no ayudar deja a los dos como estaban. [Desperdicio](../lean/Estudio_v22/Desperdicio.lean)

**Resultado.** La regla siempre puede cumplirse: en todo menú hay una opción permitida, y lo que más suma nunca está prohibido. [Siempre se puede no desperdiciar](../lean/Estudio_v22/Desperdicio.lean) Cuando ayudar no beneficia a quien ayuda, la regla obliga a ayudar si y sólo si no le cuesta nada y sirve de algo. [Cuándo obliga ayudar](../lean/Estudio_v22/Suma.lean)

**Lectura.** Es la versión más modesta de la tesis de la revisión, y no necesita sumar ni comparar a unas personas con otras. Obliga a avisar si el aviso no cuesta nada a quien lo da. Si cuesta algo, aunque sea poco, ya no obliga: es el problema del estanque (sección 6). Además, nunca exige lo imposible. La v0.7 mostró que exigir por separado toda reparación factible puede dejar sin ningún plan permitido a quien sólo puede atender a una víctima. [Toda reparación factible](../lean/Estudio_v07/Auxilio.lean)

## 4. Sin saber

**Resultado.** Aplicada con lo que se sabe, la regla prohíbe un acto si otro no es peor para nadie en ningún caso posible y es mejor para alguien en alguno. En los mineros no prohíbe ninguno de los tres. Tapar un pozo es mejor para el minero de más abajo si se acierta, y no tapar ninguno es mejor para los otros nueve si se falla. [No desperdiciar no decide los mineros](../lean/Estudio_v22/Mineros.lean)

**Lectura.** La regla mínima no basta para actuar sin saber. Elegir no tapar ninguno exige además un criterio de prudencia, como lo que se garantiza. Es una premisa distinta: el estudio la tenía desde la v0.6 como manera de juzgar planes, no como deber.

## 5. Lo que más suma

**Modelo.** Una opción es debida según la suma si ninguna otra disponible suma más entre quien elige y el otro. La suma es una hipótesis alternativa que el estudio no adopta. [Suma](../lean/Estudio_v22/Suma.lean)

**Resultado.** Cuando ayudar no beneficia a quien ayuda, la suma obliga a ayudar si y sólo si lo que da supera lo que cuesta. [Cuándo obliga ayudar](../lean/Estudio_v22/Suma.lean) Todo lo que permite vale lo mismo, así que no deja nada por encima del deber, y todo lo que pide lo permite también la regla de no desperdiciar. Si ayudar cuesta algo y da más de lo que cuesta, la regla permite ayudar y no ayudar, y ayudar suma más: es hacer más de lo debido. La suma lo obliga. [La suma no deja mérito](../lean/Estudio_v22/Suma.lean)

**Lectura.** Peter Singer defendió en 1972 este principio: si está en nuestra mano impedir que ocurra algo malo sin sacrificar nada de importancia moral comparable, debemos hacerlo. Si «comparable» quiere decir «igual o mayor», el principio pide lo mismo que la suma cuando ayudar no beneficia a quien ayuda. Singer admitió que su principio podría obligar a dar hasta que dar más causara a uno mismo y a los suyos tanto sufrimiento como el que se evita. Sacó una consecuencia: para quien vive en la abundancia, dar para salvar a alguien del hambre no es caridad, y la distinción entre deber y caridad no puede trazarse donde solemos trazarla. Dejó fuera de su argumento si hay que trazarla en otro lugar o abolirla. La suma la abole.

J. O. Urmson había defendido en 1958 que hay actos santos y heroicos que no son debidos. Su ejemplo es lanzarse sobre una granada que va a estallar para salvar la vida de otros.

## 6. El estanque y la granada

**Modelo.** Singer usó otro ejemplo: quien pasa junto a un estanque poco profundo y ve que un niño se ahoga debe sacarlo, aunque se le embarre la ropa. Una regla de clases obliga a evitar un daño de una clase de gravedad más alta que lo que cuesta evitarlo, como el escalón de la [v0.11](estudio_v11.md). Las clases son monótonas: ningún daño de una clase baja es más grave que uno de una alta. En el ejemplo, mojarse cuesta 1 y la muerte del niño pesa 100. El soldado pierde 100 para salvar a otros tres, que pesan 300. [Estanque](../lean/Estudio_v22/Estanque.lean)

**Resultado.** Con clases monótonas, la regla de clases sólo obliga donde también obliga la suma. Si todo daño es de una clase más alta que no perder nada, obliga siempre que obliga la regla de no desperdiciar. En el estanque, la regla de no desperdiciar no obliga a sacar al niño, y la de clases y la suma, sí. En la granada, la vida del soldado y las de los otros son de la misma clase: la regla de clases no obliga, y la suma, sí. En el límite entre dos clases, evitar un daño de 5 no obliga a pagar 1, y evitar uno de 6 obliga a pagar 5. [El estanque y la granada](../lean/Estudio_v22/Estanque.lean)

Las tres reglas son una sola. Cuando sólo se puede ayudar o no, y ayudar no beneficia a quien ayuda, la regla de no desperdiciar es la regla de clases con dos clases, no perder nada y perder algo, y la suma es la regla de clases con una clase para cada cantidad. [Tres reglas, una familia](../lean/Estudio_v22/Estanque.lean)

**Lectura.** La regla de no desperdiciar no recoge el juicio de Singer sobre el estanque: mojarse la ropa excusaría dejar morir al niño. La suma lo recoge, pero también obliga en la granada, contra el juicio de Urmson. De las tres reglas, sólo la de clases intermedias recoge los dos: obliga en el estanque y deja la granada como mérito. Si «comparable» quiere decir «de la misma clase o más alta», es el principio de Singer. No necesita sumar: compara la clase de lo que cuesta con la de lo que evita.

Hereda el coste del escalón: un daño apenas más grave que el límite cambia el deber. Y como las tres reglas son de la misma familia, la elección entre ellas es la elección de dónde poner los límites. Cuantas menos clases, menos obliga; con una para cada cantidad, no queda mérito. Es la disyuntiva que la [v0.10](estudio_v10.md) dejó abierta al comparar daños, entre admitir un escalón y dejar que bastantes daños leves superen a uno grave, ahora aplicada al deber.

## 7. Enumeraciones

Python comprueba que no tapar ninguno no es lo mejor en ningún caso y que es lo único que garantiza salvar a nueve. En 5.150 probabilidades de la forma k/n, con n hasta 100, comprueba que supera en la media a tapar un pozo exactamente cuando la probabilidad está entre 1/10 y 9/10. En 90 variantes con hasta 12 mineros y probabilidades en centésimas, no tapar ninguno gana en la media para alguna probabilidad si y sólo si salva a más de la mitad. Comprueba también que, según lo que se sabe, la regla de no desperdiciar permite los tres actos.

En 36.714 menús de hasta tres opciones para dos y para tres personas, siempre hay una opción permitida, y lo que más suma siempre lo está. En 60 casos de ayuda, comprueba cuándo obligan la regla y la suma. En los 15 en que ayudar cuesta algo y da más, la regla permite ayudar y no ayudar, y la suma obliga a ayudar. En 16.275 menús, todo lo que permite la suma vale lo mismo; en 5.348 de ellos, la regla de no desperdiciar permite opciones que suman distinto.

Con 8 reglas de clases monótonas, en 1.056 casos, la regla de clases sólo obliga donde obliga la suma y siempre que obliga la de no desperdiciar. Comprueba también el estanque y la granada, ésta también con los tres salvados como personas distintas, el límite entre clases y que, con dos clases o con una para cada cantidad, la regla de clases es la de no desperdiciar o la suma. [Enumeración independiente](pruebas_v22.py)

## 8. Qué cambia en el estudio

**La tesis de la revisión.** Se conserva como hipótesis, con su alcance. Lo mejor da una razón para elegirlo. El deber necesita una premisa más, y la coherencia con lo que se sabe no la aporta, porque las dos reglas de la v0.7 se aplican a los mismos hechos. Si se añade una premisa, la v0.22 propone que se refiera a lo mejor según lo que se sabe, no a lo mejor de verdad.

**Tres premisas candidatas.** No desperdiciar es la más segura: nunca exige lo imposible ni comparar a unas personas con otras, pero no obliga en el estanque. La suma obliga en el estanque y en la granada, y no deja nada por encima del deber. La regla de clases intermedias obliga en el estanque y no en la granada, con el coste del escalón. Ante la decisión de ayudar, las tres son reglas de clases, y sólo difieren en dónde ponen los límites. El estudio no adopta ninguna: quedan como hipótesis alternativas, y la elección se une a la disyuntiva de la v0.10.

**Lo que queda abierto.** Qué criterio de prudencia usar sin saber. Si un deber puede imponerse por la fuerza, cosa que el estudio distingue del deber mismo. Y la responsabilidad de quien transmite un saber, que dejó abierta la v0.20.

## 9. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas que añadieron la [v0.10](estudio_v10.md#9-supuestos-nuevos), la [v0.11](estudio_v11.md#7-supuestos-nuevos), la [v0.12](estudio_v12.md#8-supuestos-nuevos), la [v0.13](estudio_v13.md#7-supuestos-nuevos), la [v0.14](estudio_v14.md#8-supuestos-nuevos), la [v0.15](estudio_v15.md#7-supuestos-nuevos), la [v0.16](estudio_v16.md#8-supuestos-nuevos), la [v0.17](estudio_v17.md#11-supuestos-nuevos), la [v0.18](estudio_v18.md#11-supuestos-nuevos), la [v0.19](estudio_v19.md#10-supuestos-nuevos), la [v0.20](estudio_v20.md#10-supuestos-nuevos) y la [v0.21](estudio_v21.md#10-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Lo debido se juzga con lo que sabe quien decide, no con lo que es mejor de verdad | Premisa normativa propuesta | [v0.22](../lean/Estudio_v22/Mineros.lean) | Si el deber fuera hacer lo mejor de verdad, quien no sabe dónde están los mineros no podría saber qué debe, y no tapar ninguno no sería debido en ningún caso. [`lo_debido_no_es_lo_mejor`](../lean/Estudio_v22/Mineros.lean) |
| Sin saber, se decide por lo que se garantiza o por la media | Criterios alternativos | [v0.22](../lean/Estudio_v22/Mineros.lean) | Por lo que se garantiza, no tapar ninguno es lo debido siempre; por la media, sólo con una probabilidad entre 1/10 y 9/10. [`lo_debido_no_es_lo_mejor`](../lean/Estudio_v22/Mineros.lean) |
| Cada opción da un nivel a quien elige y otro a una persona distinta | Elección de representación | [v0.22](../lean/Estudio_v22/Desperdicio.lean) | Con tres personas, Python comprueba que la regla de no desperdiciar sigue pudiendo cumplirse. [`siempre_se_puede_no_desperdiciar`](../lean/Estudio_v22/Desperdicio.lean) |
| No se debe elegir una opción si otra disponible no es peor para nadie y es mejor para alguien | Hipótesis alternativa | [v0.22](../lean/Estudio_v22/Desperdicio.lean) | Sin ésta ni otra premisa de deber, ni la ayuda gratuita es debida: la v0.7 mostró que decide la regla de permiso. Con ella sola, no se debe sacar al niño del estanque si mojarse cuesta algo, ni se decide el caso de los mineros. [`cuando_obliga_ayudar`](../lean/Estudio_v22/Suma.lean) |
| Se debe hacer lo que más suma | Hipótesis alternativa | [v0.22](../lean/Estudio_v22/Suma.lean) | Obliga a ayudar siempre que lo que da supera lo que cuesta, también al sacrificio, y no deja nada por encima del deber. [`la_suma_no_deja_merito`](../lean/Estudio_v22/Suma.lean) |
| Se debe evitar un daño de una clase más grave que lo que cuesta; las clases son monótonas | Hipótesis alternativa | [v0.22](../lean/Estudio_v22/Estanque.lean) | Con dos clases es la regla de no desperdiciar, y con una para cada cantidad, la suma. Con clases intermedias, obliga en el estanque y no en la granada, y el deber cambia en el límite de una clase. [`el_estanque_y_la_granada`](../lean/Estudio_v22/Estanque.lean) · [`tres_reglas_una_familia`](../lean/Estudio_v22/Estanque.lean) |
| Lo objetivamente mejor obliga si se actúa conforme a una ética coherente con lo que se sabe | Hipótesis propuesta en la revisión | [v0.22](estudio_v22.md) | Sólo vale con una premisa añadida, y referida a lo mejor según lo que se sabe. Cada premisa candidata deja algo fuera: el estanque, el mérito de la granada o la continuidad entre clases. [`lo_debido_no_es_lo_mejor`](../lean/Estudio_v22/Mineros.lean) |

## 10. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Lo mejor y lo que se sabe (v0.22, v0.6) | Regan 1980; Parfit; Kolodny y MacFarlane 2010 | Kolodny y MacFarlane dan por obvio que se debe no tapar ninguno, y dicen que también lo respalda quien decide por la media. La v0.22 precisa que la media sólo lo respalda con una probabilidad entre 1/10 y 9/10; lo que se garantiza, siempre. |
| No desperdiciar (v0.22, v0.7, v0.19) | — | Convierte en deber la comparación de la vía personal. Obliga al aviso que no cuesta nada y siempre puede cumplirse. |
| Lo que más suma (v0.22) | Singer 1972 | Si «comparable» se lee como «igual o mayor», el principio de Singer pide lo mismo que la suma. Singer dejó fuera de su argumento si la distinción entre deber y caridad debe trazarse en otro lugar o abolirse; la suma la abole. |
| El estanque y la granada (v0.22, v0.11, v0.10) | Singer 1972; Urmson 1958 | Singer parte del deber de sacar al niño del estanque. Urmson sostiene que lanzarse sobre la granada es heroico y no debido. Si «comparable» se lee como «de la misma clase», el principio de Singer es la regla de clases, que respeta los dos juicios con el coste del escalón. |

## 11. Balance

La aportación principal es separar tres preguntas que la tesis de la revisión une: qué es lo mejor, qué se sabe y qué se debe. Lo debido se juzga con lo que se sabe, y puede ser un acto que se sabe que no es el mejor. La coherencia con lo que se sabe no basta para pasar de lo mejor al deber: hace falta una premisa. La más segura, no desperdiciar, siempre puede cumplirse, pero no obliga en el estanque ni decide sin saber. La suma obliga en el estanque y en la granada, y borra el mérito. Una regla de clases intermedias respeta los dos juicios, a costa del escalón. Ante la decisión de ayudar, las tres son la misma regla con más o menos clases, y elegir entre ellas es elegir dónde poner los escalones.

Siguen abiertos el criterio para actuar sin saber, la imposición por la fuerza y los puntos pendientes de las versiones anteriores.

## Fuentes

- Kolodny, N. y MacFarlane, J. (2010). «Ifs and Oughts». *The Journal of Philosophy* 107: 115–143. [Versión previa de los autores](https://johnmacfarlane.net/ifs-and-oughts.pdf)
- Parfit, D. «What We Together Do». Inédito; citado por Kolodny y MacFarlane.
- Regan, D. (1980). *Utilitarianism and Cooperation*. Oxford: Oxford University Press. Citado por Kolodny y MacFarlane.
- Singer, P. (1972). «Famine, Affluence, and Morality». *Philosophy & Public Affairs* 1: 229–243. [Texto reproducido por Giving What We Can](https://www.givingwhatwecan.org/en-US/get-involved/videos-books-and-essays/famine-affluence-and-morality-peter-singer)
- Urmson, J. O. (1958). «Saints and Heroes». En A. I. Melden (ed.), *Essays in Moral Philosophy*. Seattle: University of Washington Press.
- *Stanford Encyclopedia of Philosophy*: [«Supererogation»](https://plato.stanford.edu/entries/supererogation/).
