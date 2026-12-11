# TEMO v0.30 · ¿Qué añade que lo bueno sea mejor?

¿Qué se obtiene si a los dos axiomas de la v0.29 se añade que «bueno es mejor»? **Poco, y no lo que parece. Leído como «lo bueno es mejor que lo que no es bueno», el axioma hace esa comparación tan objetiva como lo sea lo bueno. Si «mejor» no va en los dos sentidos, impide además que algo que no es bueno supere a algo bueno. Pero no hace bueno lo mejor: un mal menor es mejor que uno mayor sin ser bueno. Por eso no se sigue que la verdad sea buena: los tres axiomas pueden cumplirse sin que nada lo sea. La haría buena el axioma inverso, que es la definición de Brogan: es bueno lo que es mejor que su ausencia. Pero con esa definición lo bueno deja de ser siempre mejor que lo que no lo es: un mal día con café es bueno, porque es mejor que sin café, y es peor que un buen día con dolor de cabeza, que no es bueno. Con la definición de Chisholm y Sosa, es bueno lo que es mejor que algo indiferente. Si todo se mide con una medida común, el axioma se sigue de ella; sin esa medida, como entre la autonomía y el saber, no. El axioma tampoco da un bien supremo: puede haber cosas buenas, cada una mejor que la anterior, sin ninguna mejor que todas. Entre un número finito de opciones siempre hay alguna que nada supera, pero, sin medida común, puede haber varias y ninguna mejor que todas. Y no da deberes: sigue haciendo falta un puente entre lo mejor y lo debido.** [Demostraciones en Lean](../lean/TEMO_v30.lean)

La [v0.29](TEMO_Tratado_v29.md) se conserva íntegra. Esta versión examina la pregunta que siguió a ella.

## 1. El problema

Después de la v0.29 se propuso añadir un tercer axioma: «bueno es mejor». Se preguntó qué se obtiene con él.

La frase admite varias lecturas. La más directa es que lo bueno es mejor que lo que no es bueno, y es la que se examina aquí. La inversa, «lo mejor es bueno», es otro axioma. La frase también puede leerse como una definición de «bueno» a partir de «mejor». Y de ella suele esperarse más: que la verdad sea buena, que haya un bien supremo o que lo mejor obligue.

La TEMO ya tenía varias piezas:

- La [v0.29](TEMO_Tratado_v29.md#2-los-dos-axiomas) probó que, con los dos axiomas, conocer la verdad es mejor que ignorarla para cualquiera, y llamó a eso un bien objetivo.
- La [v0.27](TEMO_Tratado_v27.md#4-basta-pensarlo) mostró que el esquema de Anselmo no concluye nada en una clase sin máximo, como la de las islas de Gaunilo.
- La [v0.10](TEMO_Tratado_v10.md#2-lo-que-ya-se-sigue) probó que, sin premisas que cambien una dimensión por otra, sólo se sigue la dominancia.
- La [v0.22](TEMO_Tratado_v22.md) y la [v0.28](TEMO_Tratado_v28.md#7-del-bien-a-la-moral) mostraron que de lo mejor no se pasa a lo debido sin una premisa más.

## 2. Lo que da el axioma

**Modelo.** Para cada perspectiva, unas cosas son buenas y otras no, y unas son mejores que otras. El axioma dice que, para cada perspectiva, lo bueno es mejor que lo que no es bueno.

**Resultado.** Si algo es bueno para todos y otra cosa no lo es para nadie, la primera es mejor que la segunda para todos. Si además «mejor» no puede ir en los dos sentidos, nada que no sea bueno es mejor que algo bueno. [Lo que da «bueno es mejor»](../lean/TEMO_v30/Bueno.lean)

**Lectura.** El axioma une dos palabras: pone lo bueno por encima de lo que no lo es. La comparación es tan objetiva como lo sea lo bueno: el axioma transmite la objetividad, pero no la crea. Que «mejor» no vaya en los dos sentidos es una premisa aparte, que casi todas las teorías de lo mejor aceptan. El axioma no dice nada de las comparaciones entre dos cosas buenas ni entre dos que no lo son. Y la mayoría de las elecciones difíciles son de esas: entre dos bienes o entre dos males.

## 3. Lo mejor no es siempre bueno

Aristóteles tuvo el mal menor por un bien: «for the lesser evil is reckoned a good in comparison with the greater evil, since the lesser evil is rather to be chosen than the greater, and what is worthy of choice is good, and what is worthier of choice a greater good». Leibniz repitió la idea en la *Teodicea*: «For as a lesser evil is a kind of good, even so a lesser good is a kind of evil if it stands in the way of a greater good».

**Modelo.** El de la sección 2, con los dos axiomas de la v0.29. Alguna frase es verdadera para todos y, para cualquiera, conocer una verdad así es mejor que ignorarla.

**Resultado.** Los dos axiomas de la v0.29 y «bueno es mejor» pueden cumplirse a la vez sin que nada sea bueno. Conocer la verdad es entonces mejor que ignorarla, para todos, sin ser bueno. [Lo que da «bueno es mejor»](../lean/TEMO_v30/Bueno.lean)

**Lectura.** «Mejor» compara y «bueno» clasifica. El axioma va de la clasificación a la comparación, no al revés. Por eso de «la verdad es mejor» y «lo bueno es mejor» no se sigue «la verdad es buena». Sería como pasar de «los perros tienen cuatro patas» y «la mesa tiene cuatro patas» a «la mesa es un perro».

Aristóteles y Leibniz llaman bien al mal menor por comparación con el mayor. Con ese sentido de «bueno», lo mejor es bueno por definición, y también el mal menor. El axioma usa «bueno» sin comparar con nada, y entonces el mal menor es mejor sin ser bueno. La TEMO ya lo distinguía: asumir un mal menor no da derecho a imponerlo.

Esto obliga a precisar la v0.29. Allí se llamó bien objetivo a lo que es mejor que otra cosa para todos, que es un sentido comparativo, como el de Aristóteles. Si «bueno» no compara, de los dos axiomas sólo se sigue que conocer la verdad es mejor que ignorarla, no que sea bueno.

## 4. ¿Qué es «bueno»?

Según la *Stanford Encyclopedia of Philosophy*, hay dos maneras clásicas de definir «bueno» a partir de «mejor». La primera es de Albert Brogan, en 1919: «One of these defines “good” as “better than its negation” and “bad” as “worse than its negation” (Brogan 1919)». La segunda es de Roderick Chisholm y Ernest Sosa, en 1966: «According to these authors, a state of affairs is indifferent if and only if it is neither better nor worse than its negation. Furthermore, a state of affairs is good if and only if it is better than some indifferent state of affairs, and bad if and only if some indifferent state of affairs is better than it».

**Modelo.** Cada estado tiene su ausencia, que es el mismo estado sin lo que se juzga. Hay cuatro días:

- un día bueno con dolor de cabeza, que vale 5;
- el mismo día sin dolor de cabeza, que vale 6;
- un día malo con café, que vale 1;
- el mismo día sin café, que vale 0.

Un día es mejor que otro si vale más. Para la definición de Chisholm y Sosa, los estados indiferentes se fijan de antemano, sin definirlos por la negación. Sin medida común, una situación es mejor que otra si tiene al menos tanta autonomía y tanto saber y no es la misma: es la dominancia de la [v0.10](TEMO_Tratado_v10.md#2-lo-que-ya-se-sigue).

**Resultado.** Con la definición de Brogan:

- Si es bueno lo que es mejor que su ausencia, los dos axiomas de la v0.29 dan algo bueno para todos: conocer la verdad.
- Un día bueno con dolor de cabeza es mejor que un día malo sin café, y ninguno de los dos es bueno.
- Un día malo con café es bueno. Aun así, es peor que el día bueno con dolor de cabeza, que no lo es.

[Mejor que su ausencia](../lean/TEMO_v30/Ausencia.lean)

Con la de Chisholm y Sosa:

- Si es bueno lo que es mejor que algún estado indiferente y todo se mide con una medida común, lo bueno es mejor que lo que no es bueno, sean cuales sean los estados indiferentes.
- Sin medida común, no. Supongamos que el estado indiferente tiene autonomía 1 y saber 1. Una situación con 2 y 2 es buena, una con 0 y 3 no lo es, y la primera no es mejor que la segunda.

[Mejor que lo indiferente](../lean/TEMO_v30/Indiferente.lean)

**Lectura.** La definición de Brogan es la inversa del axioma: hace bueno lo que es mejor que su ausencia. Con ella la verdad es buena, pero «bueno» pasa a depender de con qué se compara. Entonces «bueno es mejor» falla aun con una medida común: un buen día con dolor de cabeza es mejor que un mal día con café. Las dos ideas pueden cumplirse juntas, pero ninguna se sigue de la otra.

Con la definición de Chisholm y Sosa y una medida común, «bueno es mejor» se sigue de lo que significa «bueno», y como axioma no añade nada. Sin medida común, es una premisa con contenido. La TEMO no acepta una medida común entre sus bienes, así que, para ella, el axioma sí añade algo. Además, con esa definición la verdad sólo es buena si conocerla es mejor que algún estado indiferente. Que sea mejor que ignorarla no basta, salvo que ignorarla sea indiferente.

## 5. El bien supremo

La [v0.27](TEMO_Tratado_v27.md#4-basta-pensarlo) mostró que el esquema de Anselmo, aplicado a una clase sin máximo, no concluye nada. Leibniz sostuvo que Dios eligió el mejor de los mundos posibles: «Now this supreme wisdom, united to a goodness that is no less infinite, cannot but have chosen the best». Y añadió: «As in mathematics, when there is no maximum nor minimum, in short nothing distinguished, everything is done equally, or when that is not possible nothing at all is done: so it may be said likewise in respect of perfect wisdom, which is no less orderly than mathematics, that if there were not the best (*optimum*) among all possible worlds, God would not have produced any».

**Modelo.** El de la sección 2. Una cosa no es superada si nada es mejor que ella. Es la mejor si es mejor que todas las demás. Sin medida común, «mejor» es la dominancia, como en la sección 4.

**Resultado.**

- Todo puede ser bueno, con «bueno es mejor», cada cosa mejor que la anterior y ninguna sin superar.
- Entre un número finito de opciones, si «mejor» es transitivo y nada es mejor que sí mismo, alguna no es superada por ninguna otra.
- Con dos bienes sin medida común, la autonomía y el saber, ni la situación con 1 y 2 ni la de 2 y 1 son superadas, y ninguna es mejor que la otra: entre ellas no hay una mejor que todas.

[Sin bien supremo](../lean/TEMO_v30/Supremo.lean)

**Lectura.** «Bueno es mejor» no dice nada de lo más alto. Un bien supremo necesita una premisa sobre la clase de opciones: que tenga máximo. Entre un número finito de opciones siempre hay alguna que nada supera. Pero que nada la supere no quiere decir que sea la mejor: sin medida común, puede haber varias así y ninguna mejor que todas. Es lo que pasa en la TEMO. Para que haya un mundo mejor que todos no basta el axioma. Hace falta que alguno no sea superado, como ocurre si son finitos, y que todos puedan compararse entre sí. Si no, sólo cabe elegir entre los que nada supera con algún otro criterio.

Leibniz razona al revés: como Dios creó un mundo, tiene que haber uno mejor que todos. Ese paso no descansa en «bueno es mejor», sino en su principio de que la sabiduría perfecta no actúa cuando ninguna opción se distingue. Si, como en la revisión de la [v0.27](TEMO_Tratado_v27.md#6-dios-como-bien), se llama Dios al bien objetivo, el axioma hace a Dios mejor que todo lo que no es bueno, pero no lo mejor que pueda pensarse.

## 6. Enumeraciones

`TEMO_pruebas_v30.py` repite los resultados por enumeración, con la biblioteca estándar de Python. [Enumeraciones](TEMO_pruebas_v30.py)

- **El axioma.** De 262.144 modelos con dos perspectivas y tres estados, en 50.176 vale «bueno es mejor». En todos ellos, lo que es bueno para todos es mejor para todos que lo que no es bueno para nadie. Y si «mejor» no va en los dos sentidos, nada que no sea bueno supera a algo bueno. En 34.551 modelos, algo es mejor que otra cosa sin que ninguna de las dos sea buena. En 1.024, conocer la verdad es mejor que ignorarla para todos y nada es bueno.
- **La definición de Brogan.** Hay 256 maneras de valorar dos estados y sus ausencias. Con esa definición, lo bueno es mejor que todo lo que no es bueno en 176, y no en las otras 80. En 172 hay un mal menor: algo que no es bueno y es mejor que otra cosa que tampoco lo es.
- **La definición de Chisholm y Sosa.** Con una medida común se probaron 4.096 combinaciones de valores y estados indiferentes. En todas, lo que es mejor que algún estado indiferente es mejor que todo lo que no lo es. Sin medida común entre autonomía y saber, hay 511 conjuntos de estados indiferentes. En 248 de ellos, algo bueno no es mejor que algo que no lo es.
- **El bien supremo.** Hay 242 maneras de ordenar hasta cuatro cosas sin círculos, y en todas hay algo que nada supera. En 88 hay algo mejor que todo lo demás. En las otras 154 hay varias cosas que nada supera y ninguna mejor que todas. Con autonomía y saber sin medida común, de 511 conjuntos de situaciones, en 170 no hay ninguna mejor que todas.

## 7. Qué cambia en la TEMO

**La tesis de la revisión.** «Bueno es mejor» se conserva como axioma. Se lee como «lo bueno es mejor que lo que no es bueno», y «bueno» no compara con nada. Con esa lectura, el axioma no hace buena la verdad ni da un bien supremo ni deberes.

**Una precisión.** El bien objetivo de la v0.29 es comparativo: conocer la verdad es mejor que ignorarla, para todos. Que además sea bueno depende de cómo se defina «bueno». Con la definición de Brogan, lo es.

**Las normas N1 a N5.** No cambian. Ninguno de los tres axiomas habla del deber. Para pasar de lo mejor a lo debido hace falta un puente, como mostraron la v0.22 y la v0.28. Y que algo sea mejor no da derecho a imponerlo, como mostró la [v0.29](TEMO_Tratado_v29.md#4-imponer-la-verdad) con la verdad.

**Lo que queda abierto.** Queda por decidir si «bueno» debe comparar o no, y cuál de las dos definiciones conviene a la TEMO, la de Brogan o la de Chisholm y Sosa. También falta un criterio para elegir entre varias opciones que nada supera cuando ninguna es mejor que todas.

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) y las filas que añadieron la [v0.10](TEMO_Tratado_v10.md#9-supuestos-nuevos), la [v0.11](TEMO_Tratado_v11.md#7-supuestos-nuevos), la [v0.12](TEMO_Tratado_v12.md#8-supuestos-nuevos), la [v0.13](TEMO_Tratado_v13.md#7-supuestos-nuevos), la [v0.14](TEMO_Tratado_v14.md#8-supuestos-nuevos), la [v0.15](TEMO_Tratado_v15.md#7-supuestos-nuevos), la [v0.16](TEMO_Tratado_v16.md#8-supuestos-nuevos), la [v0.17](TEMO_Tratado_v17.md#11-supuestos-nuevos), la [v0.18](TEMO_Tratado_v18.md#11-supuestos-nuevos), la [v0.19](TEMO_Tratado_v19.md#10-supuestos-nuevos), la [v0.20](TEMO_Tratado_v20.md#10-supuestos-nuevos), la [v0.21](TEMO_Tratado_v21.md#10-supuestos-nuevos), la [v0.22](TEMO_Tratado_v22.md#9-supuestos-nuevos), la [v0.23](TEMO_Tratado_v23.md#9-supuestos-nuevos), la [v0.24](TEMO_Tratado_v24.md#11-supuestos-nuevos), la [v0.25](TEMO_Tratado_v25.md#10-supuestos-nuevos), la [v0.26](TEMO_Tratado_v26.md#9-supuestos-nuevos), la [v0.27](TEMO_Tratado_v27.md#11-supuestos-nuevos), la [v0.28](TEMO_Tratado_v28.md#10-supuestos-nuevos) y la [v0.29](TEMO_Tratado_v29.md#10-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Lo bueno es mejor que lo que no es bueno, para cada perspectiva | Axioma de la revisión; premisa de valor | [v0.30](../lean/TEMO_v30/Bueno.lean) | Con él y los dos axiomas de la v0.29, puede no haber nada bueno, y conocer la verdad es mejor sin ser bueno. [`bueno_es_mejor`](../lean/TEMO_v30/Bueno.lean) |
| «Mejor» no va en los dos sentidos | Supuesto sobre «mejor» | [v0.30](../lean/TEMO_v30/Bueno.lean) | Sin él, el axioma no impide que algo que no es bueno sea también mejor que algo bueno. [`bueno_es_mejor`](../lean/TEMO_v30/Bueno.lean) |
| Es bueno lo que es mejor que su ausencia | Definición alternativa, la de Brogan; inversa del axioma | [v0.30](../lean/TEMO_v30/Ausencia.lean) | Con ella, los axiomas de la v0.29 dan algo bueno para todos, pero lo bueno puede ser peor que lo que no lo es. [`mejor_que_su_ausencia`](../lean/TEMO_v30/Ausencia.lean) |
| Es bueno lo que es mejor que algún estado indiferente | Definición alternativa, la de Chisholm y Sosa; los estados indiferentes se fijan de antemano | [v0.30](../lean/TEMO_v30/Indiferente.lean) | Con una medida común, el axioma se sigue de ella; sin medida común, no. [`mejor_que_lo_indiferente`](../lean/TEMO_v30/Indiferente.lean) |
| Las opciones son finitas; «mejor» es transitivo y nada es mejor que sí mismo | Supuesto sobre las opciones y sobre «mejor» | [v0.30](../lean/TEMO_v30/Supremo.lean) | Con infinitas opciones, puede no haber ninguna que nada supere. Sin medida común, puede haber varias y ninguna mejor que todas. [`sin_bien_supremo`](../lean/TEMO_v30/Supremo.lean) |

## 9. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| Lo que da «bueno es mejor» (v0.30) | v0.29 | El axioma no hace buena la verdad; el bien objetivo de la v0.29 es comparativo. |
| Lo mejor no es siempre bueno (v0.30) | Aristóteles, *Ética a Nicómaco*, libro V; Leibniz, *Teodicea*, § 8 | Llaman bien al mal menor en comparación con el mayor. Si «bueno» no compara, el mal menor es mejor sin ser bueno. |
| Mejor que su ausencia (v0.30) | Brogan 1919, según la *Stanford Encyclopedia of Philosophy* | Con su definición, la verdad es buena, pero lo bueno no es siempre mejor que lo que no lo es. |
| Mejor que lo indiferente (v0.30) | Chisholm y Sosa 1966, según la misma enciclopedia | Con una medida común, el axioma se sigue de su definición; sin ella, no. |
| Sin bien supremo (v0.30) | Anselmo y Gaunilo (v0.27); Leibniz, *Teodicea*, § 8 | El axioma no da un máximo. Entre opciones finitas siempre hay alguna que nada supera, pero sin medida común puede no haber una mejor que todas. |

## 10. Balance

La aportación principal es separar lo que da «bueno es mejor» de lo que parece dar. El axioma pone lo bueno por encima de lo que no lo es. Pero no hace bueno lo mejor, ni da un bien supremo ni deberes. Con los axiomas de la v0.29, conocer la verdad es mejor que ignorarla. Para que además sea bueno hace falta otra premisa, como la definición de Brogan, y esa definición no garantiza el axioma. Con la de Chisholm y Sosa y una medida común, el axioma no añade nada. Sin medida común, como en la TEMO, tiene contenido, y no garantiza un mejor de los mundos posibles.

Siguen abiertos cómo leer «bueno», qué criterio usar entre opciones que nada supera y los puntos pendientes de las versiones anteriores.

## Fuentes

- Aristóteles. *Ética a Nicómaco*, libro V, cap. 3. Trad. de W. D. Ross. [The Internet Classics Archive](https://classics.mit.edu/Aristotle/nicomachaen.5.v.html)
- Brogan, A. P. (1919). «The Fundamental Value Universal». *The Journal of Philosophy, Psychology and Scientific Methods* 16 (4): 96–104. [DOI 10.2307/2940361](https://doi.org/10.2307/2940361). Citado según la *Stanford Encyclopedia of Philosophy*, [«Preferences»](https://plato.stanford.edu/entries/preferences/).
- Chisholm, R. M. y Sosa, E. (1966). «On the Logic of "Intrinsically Better"». *American Philosophical Quarterly* 3: 244–249. Citado según la *Stanford Encyclopedia of Philosophy*, [«Preferences»](https://plato.stanford.edu/entries/preferences/).
- Hansson, S. O. y Grüne-Yanoff, T. (2022). «Preferences». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/preferences/)
- Leibniz, G. W. (1710). *Theodicy*, parte I, § 8. Ed. de A. Farrer; trad. de E. M. Huggard a partir de la edición de C. J. Gerhardt. [Project Gutenberg, libro 17147](https://www.gutenberg.org/ebooks/17147)
