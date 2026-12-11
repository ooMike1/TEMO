# TEMO v0.31 · ¿Qué une lo bueno con lo mejor?

¿Qué principio une bien «bueno» con «mejor»? Después de la v0.30 se propusieron dos axiomas, «lo mejor es bueno» y «bueno es mejor que malo», y una definición: lo mejor en términos absolutos es aquello frente a lo cual todo lo conocido comparable es malo o peor. **«Lo mejor es bueno», leído como «todo lo que es mejor que algo es bueno», hace buena la verdad, pero borra el mal menor, que la TEMO necesita. Leído por menús, hace bueno lo que se toma sin alternativa. «Bueno es mejor que malo» es el más seguro: deja sitio al mal menor y a lo neutro, y se sigue de llamar bueno a lo que está por encima de un punto neutro y malo a lo que está por debajo, aun sin medida común. Pero no hace buena la verdad. La definición de lo mejor en términos absolutos asegura que haya algo así entre lo que se conoce, si no hay empates. Con ella, sin embargo, «lo mejor es bueno» sólo añade algo cuando no se conoce nada bueno comparable, y justo entonces puede hacer bueno lo malo: el mal mayor, si sólo se conocen males, o lo que no se puede comparar con nada conocido. Y si tuviera que valer se sepa lo que se sepa, todo sería bueno.** [Demostraciones en Lean](../lean/TEMO_v31.lean)

La [v0.30](TEMO_Tratado_v30.md) se conserva íntegra. Esta versión examina las propuestas que siguieron a ella.

## 1. El problema

Después de la v0.30 se preguntó si «lo mejor es bueno» sería un axioma interesante, y si lo sería «bueno es mejor que malo». Después se propuso una definición: «lo mejor en términos absolutos significa que todo lo conocido comparable es malo o peor». La definición precisa qué es «lo mejor» en el primer axioma: no lo mejor de un menú, sino de todo lo que se conoce y se puede comparar.

La TEMO ya tenía varias piezas:

- La [v0.30](TEMO_Tratado_v30.md#3-lo-mejor-no-es-siempre-bueno) mostró que un mal menor es mejor que uno mayor sin ser bueno. La TEMO necesita esa distinción: asumir un mal menor no da derecho a imponerlo.
- La [v0.30](TEMO_Tratado_v30.md#4-qué-es-bueno) presentó dos definiciones de «bueno» a partir de «mejor»: la de Brogan, mejor que su ausencia, y la de Chisholm y Sosa, mejor que algo indiferente.
- La [v0.30](TEMO_Tratado_v30.md#5-el-bien-supremo) mostró que entre infinitas opciones puede no haber ninguna que nada supere y que, sin medida común, puede no haber ninguna mejor que todas.
- La [v0.29](TEMO_Tratado_v29.md#2-los-dos-axiomas) dio dos axiomas con los que conocer la verdad es mejor que ignorarla, para cualquiera.
- La [v0.22](TEMO_Tratado_v22.md#2-lo-mejor-y-lo-que-se-sabe) concluyó que una ética coherente con lo que se sabe obliga, como mucho, a lo mejor según lo que se sabe.
- La [v0.10](TEMO_Tratado_v10.md#2-lo-que-ya-se-sigue) compara sin medida común mediante la dominancia.

## 2. Lo mejor es bueno

**Modelo.** El de la v0.30: unas cosas son buenas y otras no, y unas son mejores que otras. Se examinan tres lecturas del axioma:

- todo lo que es mejor que algo es bueno;
- lo mejor de cada menú es bueno, es decir, lo que en un menú de opciones es mejor que todas las demás;
- lo mejor de todo es bueno.

**Resultado.**

- Si todo lo que es mejor que algo es bueno, los dos axiomas de la v0.29 dan algo bueno para todos: conocer la verdad.
- Pero entonces no hay males menores: nada que no sea bueno es mejor que algo.
- Con «bueno es mejor» y algo que no sea bueno, «bueno» pasa a significar «mejor que algo».
- Si lo mejor de cada menú es bueno y hay menús de una sola opción, todo es bueno. Con menús de dos opciones, es bueno todo lo que es mejor que otra cosa.
- Con «bueno es mejor» y asimetría, si algo es bueno, no puede ser que lo mejor de todo no lo sea.

[Lo mejor es bueno](../lean/TEMO_v31/LoMejor.lean)

**Lectura.** La primera lectura da a «bueno» el sentido comparativo de Aristóteles y Leibniz, que la v0.30 citó: el mal menor es un bien frente al mayor. Hace buena la verdad, pero también todo lo que gana alguna comparación: el dolor leve frente al grave, una muerte frente a dos. La TEMO no puede aceptarla sin perder el mal menor. Además, junto a «bueno es mejor», «bueno» deja de clasificar y sólo compara.

La lectura por menús es aún más fuerte. Cuando no hay elección, la única opción es la mejor del menú, y sería buena. Si todo menú tiene al menos dos opciones, equivale a la primera lectura.

La tercera no hace falta como axioma, porque se sigue de «bueno es mejor» en cuanto algo es bueno. Pero no asegura que haya algo mejor que todo.

## 3. Bueno es mejor que malo

**Modelo.** El de la sección 2, con una clase más: lo malo. El axioma dice que lo bueno es mejor que lo malo. Puede haber cosas que no son buenas ni malas. Un punto neutro separa lo bueno de lo malo si es bueno lo que es mejor que él y malo lo que es peor, como en la definición de Chisholm y Sosa. Sin medida común, «mejor» es la dominancia entre autonomía y saber, y el punto neutro tiene autonomía 1 y saber 1. Con la definición de Brogan, es malo lo que es peor que su ausencia.

**Resultado.**

- Si lo malo no es bueno, «bueno es mejor» implica «bueno es mejor que malo».
- Si nada es mejor que sí mismo, nada es a la vez bueno y malo.
- Con un punto neutro y «mejor» transitivo, el axioma se sigue de llamar bueno a lo que está por encima del punto y malo a lo que está por debajo.
- Sin medida común, el axioma vale. Una situación con autonomía 1 y saber 0 es mala y es mejor que otra con 0 y 0, también mala: es un mal menor. Una con 0 y 3 no es buena ni mala. Y «bueno es mejor» falla.
- Con los dos axiomas de la v0.29, conocer la verdad puede ser malo para todos sin que nada sea bueno.
- Con las definiciones de Brogan, el axioma falla. Un día malo con café es bueno, porque es mejor que sin café. Un día bueno con dolor de cabeza es malo, porque es peor que sin dolor. Y el primero es peor que el segundo.

[Bueno es mejor que malo](../lean/TEMO_v31/BuenoMalo.lean)

**Lectura.** El axioma es más débil que «bueno es mejor». Pone lo bueno por encima de lo malo, pero no de todo lo que no es bueno. Por eso deja sitio al mal menor y a lo neutro, y la TEMO puede aceptarlo sin perder nada. Además, obliga a juzgar cada situación en conjunto: una situación buena en un aspecto y mala en otro no puede contar a la vez como buena y como mala.

Con un punto neutro, como en la definición de Chisholm y Sosa, el axioma se sigue de lo que significan «bueno» y «malo», incluso sin medida común. Como axioma no añade nada, pero tampoco cuesta nada. Con la definición de Brogan, en cambio, falla. Y no hace buena la verdad: conocerla puede ser mejor que ignorarla y, aun así, malo, como ocurre con una verdad dolorosa.

## 4. Lo mejor en términos absolutos

La propuesta dice: «lo mejor en términos absolutos significa que todo lo conocido comparable es malo o peor». Con ella, «lo mejor es bueno» afirma que lo mejor en términos absolutos es bueno. La definición recuerda la fórmula de Anselmo, que la [v0.27](TEMO_Tratado_v27.md#4-basta-pensarlo) examinó, con tres cambios: compara con lo que se conoce, no con lo que puede pensarse; sólo compara con lo que se puede comparar; y le basta que lo demás sea malo, aunque no sea peor.

**Modelo.** Unas cosas se conocen, unas se pueden comparar con otras, unas son malas, otras buenas y unas son mejores que otras. Algo es lo mejor en términos absolutos si se conoce y todo lo demás que se conoce y se puede comparar con ello es malo o peor que ello. Hay tres ejemplos:

- Muertes evitables: pueden morir cero, una o dos personas. Que muera alguien es malo, y es mejor que mueran menos.
- Dos cosas igual de buenas: se pueden comparar, ninguna es mala y ninguna es mejor que la otra.
- Sin medida común: situaciones con autonomía y saber, con la dominancia como «mejor» y el punto neutro de la sección 3.

**Resultado.** Lo que da la definición:

- Hay algo mejor en términos absolutos si se cumplen tres condiciones: se conoce algo y lo conocido es finito; «mejor» es transitivo y nada es mejor que sí mismo; y, de dos cosas distintas que se pueden comparar, una es mejor que la otra.
- Si se sabe que puede no morir nadie, que muera una persona no es lo mejor en términos absolutos, aunque sea lo mejor al elegir entre que mueran una o dos.
- Si lo bueno es mejor que lo malo, la cláusula «malo» no añade nada cuando lo mejor es bueno.
- Supongamos que «mejor» no va en los dos sentidos, que nada es bueno y malo a la vez y que se conoce algo bueno comparable con lo mejor en términos absolutos. Con «bueno es mejor», no puede ser que lo mejor no sea bueno. Con «bueno es mejor que malo», no es malo.

[Lo mejor en términos absolutos](../lean/TEMO_v31/Absoluto.lean)

Dónde falla «lo mejor es bueno» con esa definición:

- Si tuviera que valer se sepa lo que se sepa, todo sería bueno. Basta con conocer una sola cosa: entonces es lo mejor.
- Si sólo se conocen males, cualquiera de ellos es lo mejor en términos absolutos, también el mayor. Si sólo se sabe que pueden morir una o dos personas, que mueran dos lo es. Si se sabe además que puede no morir nadie, ya no. Sin la cláusula «malo», lo sería el mal menor.
- Entre dos cosas igual de buenas, ninguna es lo mejor en términos absolutos.
- Sin medida común, si todo lo conocido cuenta como comparable, entre una situación con 1 y 2 y otra con 2 y 1 no hay nada mejor en términos absolutos. Si sólo cuenta lo que se puede comparar, entre una con 1 y 0 y otra con 0 y 3 lo son las dos. La primera es mala, la segunda no es buena ni mala, y ninguna es buena.

[Límites de lo mejor en términos absolutos](../lean/TEMO_v31/Absoluto.lean)

**Lectura.** La definición acierta en dos cosas. Compara con todo lo que se conoce, no con un menú. Así, el mal menor deja de ser lo mejor en cuanto se conoce algo mejor que no es malo: una muerte no es lo mejor si se sabe que puede no morir nadie. Y se limita a lo conocido y comparable, con lo que evita el problema de la v0.30: entre opciones finitas y sin empates, siempre hay algo mejor en términos absolutos.

Con ella, sin embargo, «lo mejor es bueno» queda entre dos casos. Si se conoce algo bueno comparable con lo mejor, el axioma se sigue de «bueno es mejor» y no añade nada. Si no se conoce, añade algo, pero justo ahí falla: hace bueno el mal mayor cuando sólo se conocen males, y lo que no se puede comparar con nada conocido, aunque sea malo.

El problema está en dos palabras. «Conocido» hace que lo mejor dependa de lo que se sabe: quien conoce poco tiene por lo mejor lo menos malo que conoce. Es la misma relatividad que la v0.22 encontró en el deber, donde lo mejor según lo que se sabe no es lo mejor de verdad. «Comparable» hace que gane lo que no compite. La TEMO no acepta una medida común entre sus bienes, así que muchas cosas no se pueden comparar, y la definición las haría las mejores.

La teoría de la elección conoce un problema parecido. Según la *Stanford Encyclopedia of Philosophy*, «When the underlying preference relation is incomplete, there may not be an element that is preferred to all other elements». Para evitarlo, se eligen «those elements that are not dispreferred to any other elements of the set». La definición se acerca a ese segundo camino: al dejar fuera lo que no se puede comparar, asegura que haya algo que elegir. Pero poder elegirse no basta para ser bueno.

Cada arreglo tiene un precio:

- Quitar la cláusula «malo» hace del mal menor conocido lo mejor, y el axioma lo haría bueno, como la primera lectura.
- Exigir que lo mejor no sea malo evita hacer bueno el mal mayor, pero no lo neutro: la situación con 0 y 3 seguiría siendo lo mejor sin ser buena.
- Contar como comparable todo lo conocido puede dejar sin nada mejor en términos absolutos, como entre las situaciones con 1 y 2 y con 2 y 1.
- Leer «peor» como «no mejor» resuelve los empates, y nada más.
- Fijar qué se conoce evita que todo sea bueno, pero no el caso de quien sólo conoce males.

## 5. Enumeraciones

`TEMO_pruebas_v31.py` repite los resultados por enumeración, con la biblioteca estándar de Python. [Enumeraciones](TEMO_pruebas_v31.py)

- **Lo mejor es bueno.** De 512 modelos con tres cosas, en 125 todo lo que es mejor que algo es bueno. En ninguno de ellos hay un mal menor, y lo hay en 207 de los demás. En los 16 modelos con este axioma, «bueno es mejor» y algo que no es bueno, «bueno» coincide con «mejor que algo». Si lo mejor de cada menú es bueno y hay menús de una sola opción, todo es bueno. Con menús de al menos dos opciones, equivale a la primera lectura, y en 61 modelos vale sin que todo sea bueno. Con «bueno es mejor», asimetría y algo bueno, lo mejor de todo es bueno en los 24 modelos que lo tienen.
- **Bueno es mejor que malo.** De 4.096 modelos con tres cosas, el axioma vale en 1.248, y en ninguno hay algo bueno y malo a la vez. Siempre que vale «bueno es mejor» y lo malo no es bueno, vale también este. En 384 vale este y no aquel. En 243 hay un mal menor, en 1.024 algo que no es bueno ni malo, y en 128 conocer la verdad es mejor que ignorarla, es malo y nada es bueno. Con un punto neutro, el axioma vale en los 19 órdenes transitivos sobre tres cosas, sea cual sea el punto. Sin medida común entre autonomía y saber, vale en los 9 puntos neutros posibles, y en 5 de ellos falla «bueno es mejor». Con la definición de Brogan, de 256 valoraciones, el axioma falla en 40.
- **Lo mejor en términos absolutos.** Se recorrieron 77.824 combinaciones de órdenes, comparaciones, males, bienes y conocimientos sobre tres cosas. Hay algo mejor en términos absolutos en las 38.080 que conocen algo y no tienen empates. Con empates, falta en 1.976. En las 23.104 en que todo lo conocido es malo, cualquier cosa conocida es lo mejor en términos absolutos. Con «bueno es mejor», asimetría y nada bueno y malo a la vez, «lo mejor es bueno» falla en 9.918, y en ninguna de ellas se conoce algo bueno comparable. Si tuviera que valer se sepa lo que se sepa, todo sería bueno. Con una medida común, de 27 valoraciones, en 11 no hay nada mejor en términos absolutos, siempre por un empate arriba. Sin medida común, de 511 conjuntos de situaciones conocidas, si todo cuenta como comparable, en 160 no hay nada mejor en términos absolutos. Si sólo cuenta lo comparable, siempre lo hay, pero en 127 algo así no es bueno, y en 15 es malo.

## 6. Qué cambia en la TEMO

**La tesis de la revisión.** Las tres propuestas se conservan como hipótesis, con su alcance:

- «Lo mejor es bueno» no puede valer en general ni por menús sin borrar el mal menor o hacerlo todo bueno. Con la definición propuesta de lo mejor en términos absolutos, sólo es aceptable donde se conoce algo bueno comparable, y ahí ya se sigue de «bueno es mejor».
- «Bueno es mejor que malo» es compatible con la TEMO y, con un punto neutro, se sigue de las definiciones. Es la manera más segura de unir «bueno» con «mejor».
- La definición de lo mejor en términos absolutos asegura que haya algo mejor entre lo que se conoce, pero lo hace depender de lo que se sabe y de lo que se puede comparar.

**Las normas N1 a N5.** No cambian. Ninguna de las propuestas habla del deber, y de lo mejor no se pasa a lo debido sin un puente, como mostraron la v0.22 y la v0.28.

**Lo que queda abierto.** Queda por decidir si la TEMO toma como axioma «bueno es mejor», de la v0.30, o el más débil «bueno es mejor que malo». También falta fijar qué cuenta como conocido en la definición de lo mejor y qué hacer con lo que no se puede comparar.

## 7. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) y las filas que añadieron la [v0.10](TEMO_Tratado_v10.md#9-supuestos-nuevos), la [v0.11](TEMO_Tratado_v11.md#7-supuestos-nuevos), la [v0.12](TEMO_Tratado_v12.md#8-supuestos-nuevos), la [v0.13](TEMO_Tratado_v13.md#7-supuestos-nuevos), la [v0.14](TEMO_Tratado_v14.md#8-supuestos-nuevos), la [v0.15](TEMO_Tratado_v15.md#7-supuestos-nuevos), la [v0.16](TEMO_Tratado_v16.md#8-supuestos-nuevos), la [v0.17](TEMO_Tratado_v17.md#11-supuestos-nuevos), la [v0.18](TEMO_Tratado_v18.md#11-supuestos-nuevos), la [v0.19](TEMO_Tratado_v19.md#10-supuestos-nuevos), la [v0.20](TEMO_Tratado_v20.md#10-supuestos-nuevos), la [v0.21](TEMO_Tratado_v21.md#10-supuestos-nuevos), la [v0.22](TEMO_Tratado_v22.md#9-supuestos-nuevos), la [v0.23](TEMO_Tratado_v23.md#9-supuestos-nuevos), la [v0.24](TEMO_Tratado_v24.md#11-supuestos-nuevos), la [v0.25](TEMO_Tratado_v25.md#10-supuestos-nuevos), la [v0.26](TEMO_Tratado_v26.md#9-supuestos-nuevos), la [v0.27](TEMO_Tratado_v27.md#11-supuestos-nuevos), la [v0.28](TEMO_Tratado_v28.md#10-supuestos-nuevos), la [v0.29](TEMO_Tratado_v29.md#10-supuestos-nuevos) y la [v0.30](TEMO_Tratado_v30.md#8-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Todo lo que es mejor que algo es bueno | Hipótesis propuesta; primera lectura de «lo mejor es bueno» | [v0.31](../lean/TEMO_v31/LoMejor.lean) | Con ella, la verdad es buena, pero no hay mal menor; con «bueno es mejor», «bueno» significa «mejor que algo». [`lo_mejor_es_bueno`](../lean/TEMO_v31/LoMejor.lean) |
| Lo mejor de cada menú es bueno | Hipótesis alternativa | [v0.31](../lean/TEMO_v31/LoMejor.lean) | Con menús de una opción, todo es bueno; con menús de al menos dos, equivale a la primera lectura. [`lo_mejor_es_bueno`](../lean/TEMO_v31/LoMejor.lean) |
| Lo bueno es mejor que lo malo | Hipótesis propuesta; premisa de valor más débil que la de la v0.30 | [v0.31](../lean/TEMO_v31/BuenoMalo.lean) | Deja sitio al mal menor y a lo neutro. Con un punto neutro se sigue de las definiciones; con las de Brogan, falla. No hace buena la verdad. [`bueno_mejor_que_malo`](../lean/TEMO_v31/BuenoMalo.lean) |
| Lo mejor en términos absolutos es lo conocido frente a lo cual todo lo demás conocido y comparable es malo o peor | Definición propuesta | [v0.31](../lean/TEMO_v31/Absoluto.lean) | Existe entre opciones finitas sin empates. Depende de lo que se conoce, y hace lo mejor al mal mayor si sólo se conocen males y a lo que no se puede comparar con nada conocido. [`lo_mejor_absoluto`](../lean/TEMO_v31/Absoluto.lean), [`limites_de_lo_mejor_absoluto`](../lean/TEMO_v31/Absoluto.lean) |
| Lo mejor en términos absolutos es bueno | Hipótesis propuesta; lectura absoluta de «lo mejor es bueno» | [v0.31](../lean/TEMO_v31/Absoluto.lean) | Si se conoce algo bueno comparable, se sigue de «bueno es mejor»; si no, puede hacer bueno lo malo; si vale se sepa lo que se sepa, todo es bueno. [`limites_de_lo_mejor_absoluto`](../lean/TEMO_v31/Absoluto.lean) |
| De dos cosas distintas que se pueden comparar, una es mejor que la otra | Supuesto sobre «comparable»: no hay empates | [v0.31](../lean/TEMO_v31/Absoluto.lean) | Con empates, puede no haber nada mejor en términos absolutos. [`limites_de_lo_mejor_absoluto`](../lean/TEMO_v31/Absoluto.lean) |

## 8. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| Lo mejor es bueno (v0.31) | Aristóteles, *Ética a Nicómaco*, libro V; Leibniz, *Teodicea*, § 8 (v0.30) | Su sentido comparativo de «bueno» es la primera lectura. Con él, el mal menor es bueno, y deja de haber males menores en el sentido de la TEMO. |
| Bueno es mejor que malo (v0.31) | Brogan 1919; Chisholm y Sosa 1966 (v0.30) | Con un punto neutro, como en Chisholm y Sosa, el axioma se sigue de las definiciones; con las de Brogan, falla. |
| Lo mejor en términos absolutos (v0.31) | Hansson y Grüne-Yanoff, «Preferences», *Stanford Encyclopedia of Philosophy* | Sin comparaciones completas puede no haber nada preferido a todo. Elegir lo que nada supera asegura una elección, pero no que sea buena. |
| Lo mejor en términos absolutos (v0.31) | Anselmo (v0.27); Leibniz, *Teodicea*, § 8 (v0.30) | Anselmo compara con lo que puede pensarse; la definición, con lo que se conoce. Si se conociera todo, se acercaría al óptimo de Leibniz, que sin medida común puede no existir. |
| Lo mejor según lo que se sabe (v0.31) | Kolodny y MacFarlane 2010 (v0.22) | La definición hace depender lo mejor de lo que se sabe, como la v0.22 hizo con el deber. |

## 9. Balance

La aportación principal es separar las maneras de unir «bueno» con «mejor» que la TEMO puede aceptar de las que no. Leído en general, «lo mejor es bueno» borra el mal menor; leído por menús, hace bueno lo que no tiene alternativa. «Bueno es mejor que malo» es compatible con la TEMO y, con un punto neutro, gratuito. La definición de lo mejor en términos absolutos asegura que haya algo mejor entre lo que se conoce si no hay empates. Pero, con ella, «lo mejor es bueno» sólo añade algo donde no se conoce nada bueno comparable, y ahí hace bueno lo malo. De todas las propuestas, sólo la primera lectura de «lo mejor es bueno» hace buena la verdad, y lo hace a costa del mal menor.

Siguen abiertos qué axioma une «bueno» con «mejor» en la TEMO, cómo fijar lo conocido, qué hacer con lo que no se puede comparar y los puntos pendientes de las versiones anteriores.

## Fuentes

- Hansson, S. O. y Grüne-Yanoff, T. (2022). «Preferences». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/preferences/)

Las demás obras citadas figuran en las fuentes de la [v0.22](TEMO_Tratado_v22.md#fuentes), la [v0.27](TEMO_Tratado_v27.md#fuentes) y la [v0.30](TEMO_Tratado_v30.md#fuentes).
