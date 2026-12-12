# Estudio v0.16 · ¿Puede la muerte quedar fuera de la suma si la elección depende del menú?

¿Puede sostenerse que ningún número de daños menores supera a una muerte sin pagar los costes de la v0.14 y la v0.15? **Sólo para las muertes largas, y el coste pasa a la elección.** Renunciar a la transitividad no basta. Sin ella, una clase de daños que impide sumar sigue teniendo que contener todas las muertes y, si las muertes pueden ser tan cortas como se quiera, todos los daños. Lo que evita esos costes es que la relevancia dependa de la distancia entre los daños, como propone Alex Voorhoeve. Entonces un dolor intenso puede ser más grave que la muerte más corta, como juzga quien lo sufre, y aun así ningún número de dolores intensos supera a una muerte larga. El precio es exacto: siempre hay un menú del que no puede elegirse nada sin que la elección dependa del menú o contradiga una comparación por pares. La versión examina también una idea propuesta durante la revisión: la muerte como aumento de la probabilidad de que el universo deje de contener conciencia. Lo que una muerte añade a esa probabilidad es la probabilidad de que ese ser hubiera sido el último consciente. En un universo poblado es ínfima. Si se le da un valor sin límite, obliga a seguir contra su juicio a cualquiera que pueda ser el último. [Demostraciones en Lean](../lean/Estudio_v16.lean)

La [v0.15](estudio_v15.md) se conserva íntegra. Esta versión precisa dos resultados de la [v0.14](estudio_v14.md) y examina la salida del menú que dejó abierta la [v0.10](estudio_v10.md).

## 1. El problema

La v0.10 mostró que los pequeños pasos entre gravedades, la transitividad y la relevancia no pueden valer juntos. Quien sostiene que ninguna cantidad de molestias supera a una muerte tiene dos salidas. Puede conservar la transitividad y admitir un escalón, o renunciar a ella y aceptar que la elección dependa del menú. La [v0.11](estudio_v11.md) justificó el escalón como una diferencia de clase. La v0.14 mostró su coste cuando la muerte pesa por el futuro que quita: con pasos entre muertes, la clase que impide sumar contiene todas las muertes y, sin unidad mínima, todos los daños. La v0.15 añadió que, si cada muerte pesa infinito, ningún dolor puede ser más grave que la muerte más corta, en contra del juicio de quien sufre.

Queda la segunda salida. La v0.10 advirtió que el estudio podía adoptarla, pero «tendría que explicar por qué una opción ausente cambia lo que se debe a los presentes». Esta versión pregunta si esa salida evita los costes anteriores y qué cuesta exactamente.

## 2. Sin transitividad, la clase no cambia

**Resultado.** Los dos resultados de la v0.14 sobre la clase no necesitan la transitividad. Si una clase que impide sumar contiene una muerte, contiene también la que quita una unidad menos. Si no la contuviera, los pasos entre muertes cruzarían la frontera de la clase en un solo paso, y la relevancia lo prohíbe. Las muertes más largas entran por la privación y la separación, que tampoco usan la transitividad. Si cada daño es más grave que alguna muerte, la clase lo contiene todo. [Sin transitividad, la clase no cambia](../lean/Estudio_v16/Menu.lean)

**Resultado.** El alcance exacto de la v0.14 vale igual sin exigir la transitividad. Hay un régimen con número, gravedad, pasos entre muertes y relevancia de clase exactamente cuando las clases están separadas y la clase alta contiene todas las muertes o ninguna. [Alcance sin transitividad](../lean/Estudio_v16/Menu.lean)

**Lectura.** En esos resultados, la transitividad era una premisa redundante. Renunciar a ella no rescata la clase. El primer coste de la v0.15 tampoco dependía de ella, porque la separación se prueba comparando a una persona con otra. [Separación necesaria](../lean/Estudio_v11/Clase.lean) Para que la salida del menú sirva de algo, tiene que cambiar también la forma de la relevancia.

## 3. Relevancia local

**Modelo.** Voorhoeve propone agregar sólo las pretensiones relevantes: las que son lo bastante cercanas en fuerza a la más fuerte con la que compiten. Se toma el ejemplo de la v0.14: una molestia, un dolor intenso pasajero y muertes que quitan 1, 2, 3… unidades de futuro. Para quien lo sufre, el dolor intenso es más grave que la muerte más corta. Dos daños son cercanos si la gravedad de uno no pasa del doble de la del otro. Entre daños cercanos se suman los niveles, como en la v0.15. Entre daños alejados pasa delante el más grave, sea cual sea el número. Es un modelo para probar que la salida es coherente, no una propuesta. [Relevancia local](../lean/Estudio_v16/Ejemplo.lean)

**Resultado.** El régimen cumple el número, la gravedad y los pasos entre muertes. Un dolor intenso es peor que la muerte más corta. Una muerte que quita tres unidades o más pasa delante de cualquier número de dolores intensos, y cualquier otro daño pasa delante de cualquier número de molestias. El régimen no es transitivo. [El ejemplo local](../lean/Estudio_v16/Ejemplo.lean)

**Lectura.** La relevancia local evita los costes de la v0.14 y la v0.15. Respeta el juicio de quien prefiere vivir algo menos antes que pasar un dolor insoportable. Conserva los pasos entre muertes. Y una muerte larga queda fuera de la suma. Con transitividad ocurría lo contrario: en el ejemplo de la v0.14, bastantes dolores intensos superaban a cualquier muerte. [Ejemplo de la privación](../lean/Estudio_v14/Ejemplo.lean) Pero no todas las muertes quedan fuera de la suma: las cortas se suman con los dolores intensos. Queda fuera la muerte que está lejos, en gravedad, del daño con que se compara.

## 4. El precio: elegir según el menú

**Requisitos.** *Elección binaria*: de un par no se elige la opción superada. *Alfa*, de Amartya Sen: lo que se elige de un menú se elige también del par que forma con cualquier otra opción del menú. La v0.10 los usó con un ciclo de tres opciones. [Elegir en un ciclo](../lean/Estudio_v10/Menu.lean)

**Resultado.** Si cada opción de un menú es superada por otra del mismo menú, no puede elegirse ninguna respetando ambos requisitos. [Sin máximo no hay elección](../lean/Estudio_v16/Menu.lean)

**Resultado.** Sea un daño más grave que alguna muerte. Supongamos la gravedad, los pasos entre muertes y que una muerte más larga deba evitarse antes que cualquier número de ese daño. Entonces hay un menú finito en el que cada opción es superada por otra del mismo menú. De él no puede elegirse nada respetando la elección binaria y alfa. No se supone la transitividad: el resultado prueba que falla. [El precio de la prioridad](../lean/Estudio_v16/Menu.lean)

**Ejemplo.** Se puede salvar a cuatro personas de un dolor intenso, a dos de una muerte que quita dos unidades o a una de una muerte que quita tres. En el ejemplo local, salvar a las cuatro supera a salvar a las dos, salvar a las dos supera a salvar a la una y salvar a la una supera a salvar a las cuatro. De este menú no puede elegirse nada respetando los dos requisitos. [El ejemplo local](../lean/Estudio_v16/Ejemplo.lean)

**Lectura.** Quien quiera elegir siempre algo tiene que renunciar a alfa o a la elección binaria. Si renuncia a la elección binaria, abandona alguno de los juicios por pares que motivaban la salida. Si sólo permite elegir lo que nada supera, en ese menú no puede elegir nada. Si renuncia a alfa, la elección depende del menú. Python ensaya una regla al estilo de Voorhoeve, que mide la relevancia frente al daño más grave del menú. Ante el menú del ejemplo, salva a las dos personas. Si no estuviera la una, salvaría a las cuatro. Una persona a la que no salva decide que las cuatro no cuenten.

Sin unidad mínima, como en la v0.14, cada daño es más grave que alguna muerte lo bastante corta. Entonces el resultado vale para cualquier daño que deba ceder ante una muerte larga, también para la molestia. El precio no es un caso raro. Acompaña a cada daño que la salida quiere dejar fuera de la suma.

**¿Es aceptable?** La v0.15 rechazó que lo que se debe a alguien dependa de seres a los que la elección no afecta. La dependencia del menú se parece, pero no es igual. La persona a la que no se salva sí está en juego: si su opción está en el menú, puede salvarse. Por eso esta dependencia es más defendible que la prima de la v0.15. Pero las cuatro personas del ejemplo pueden objetar que su pretensión no contó por la de alguien a quien tampoco se salvó. El estudio exige consideración imparcial, y la objeción la toca de lleno.

Larry Temkin sostiene que quizá haya que renunciar a la transitividad de lo que es mejor considerado todo, porque algo que hoy parece muy plausible tiene que abandonarse. Joe Horton sostiene, con un argumento que usa el riesgo, que no puede haber una forma adecuada de agregación parcial y que la única respuesta plausible es agregar siempre. La v0.16 no resuelve esa disputa. Muestra que, en el estudio, la salida del menú es coherente y qué paga.

## 5. La muerte como aumento del riesgo

**Tesis examinada.** La muerte podría entenderse como un aumento de la probabilidad de que el universo deje de contener conciencia.

**Modelo.** Hay una lista finita de escenarios igual de probables. Una opción da a cada ser un destino en cada escenario. La probabilidad de que el universo quede sin conciencia es la proporción de escenarios en que nadie sigue consciente. [Probabilidad](../lean/Estudio_v16/Probabilidad.lean)

**Lo que añade una muerte.** Si un ser muere, el universo queda sin nadie en los mismos escenarios que antes y, además, en aquellos en que ese ser habría sido el único consciente. El aumento es exactamente la probabilidad de que fuera el último. Es un resultado definicional, que Python comprueba en 512 modelos. Con una prima finita, la tesis añade a cada muerte la prima multiplicada por esa probabilidad.

**Lectura.** Esa probabilidad depende de los demás. Supongamos que cada ser sigue con probabilidad de un medio, con independencia de los otros. Con diez seres, la de ser el último es de 1 entre 1024. Con cien, de 1 entre unos 10³⁰. Con ocho mil millones, el número que va detrás de «1 entre» tiene unos 2400 millones de cifras. Y la probabilidad es nula si otro ser, quizá en otra galaxia, sigue con seguridad. En un universo poblado, una prima finita apenas añade peso a una muerte. El peso de cada muerte sigue dependiendo de lo que pierde quien muere, como en la v0.14.

**Resultado.** Supongamos una prima en riesgo sin límite, en su forma más débil. Si una opción sólo deja el universo sin nadie en escenarios en que también lo deja otra, y ésta en alguno más, la primera es mejor. No hace falta medir probabilidades. Entonces, para cualquier ser que en algún escenario sería el único consciente, la opción en que sigue es mejor que la opción en que muere. Lo es aunque él prefiera morir y nadie más resulte afectado. Con un solo escenario es el resultado del último de la v0.15. [Basta poder ser el último](../lean/Estudio_v16/Probabilidad.lean)

**Lectura.** En la v0.15, la prima sólo iba contra el juicio del último ser consciente. Con riesgo, va contra el de cualquiera que pueda serlo, y con incertidumbre real puede serlo casi cualquiera. Nadie podría preferir morir antes que seguir en agonía. La prima tampoco distingue la muerte de otros sucesos. Un nacimiento reduce la probabilidad de que no quede nadie, y con una prima sin límite pesaría más que cualquier daño a quienes ya existen. Esto lleva a la cuestión, abierta desde la v0.15, de si cuentan los seres que podrían llegar a existir.

Derek Parfit comparó la paz, una guerra nuclear que mata al 99 % de la humanidad y otra que la mata entera. Juzgó que la diferencia entre las dos guerras es mucho mayor que la que hay entre la paz y la primera, porque la segunda acaba con todo el futuro de la humanidad. La idea examinada se le parece, pero Parfit cuenta las vidas futuras que se pierden, no un valor de que haya conciencia. Hayden Wilkinson defiende el fanatismo: preferir una probabilidad ínfima de un valor enorme a un valor modesto seguro. Según él, evitarlo obliga, entre otras cosas, a que el orden entre loterías dependa de sucesos lejanos que la elección no afecta. Es la propiedad que la v0.15 usó contra la prima. Si Wilkinson tiene razón con sus premisas, esa propiedad no basta para decidir entre una prima en riesgo y su rechazo. Queda el conflicto con el juicio de quien sufre.

## 6. Enumeraciones

Python comprueba la clase en una ventana con la molestia, el dolor intenso y cinco muertes. De las 128 clases posibles, 3 admiten un régimen sin exigir la transitividad, y son las que da el criterio de la v0.14. De ellas, 2 contienen alguna muerte. Si la molestia es más grave que la muerte más corta, la única clase con alguna muerte que admite un régimen es la de todos los daños. El ejemplo local cumple sus premisas con hasta diez personas y siete muertes, y tiene 899 fallos de transitividad y 259 ciclos de tres cargas, ninguno con molestias. Con la molestia más grave que la muerte más corta, el mismo régimen cumple esas premisas, las muertes de tres unidades o más pasan delante de cualquier número de molestias hasta 999, y 99 ciclos de tres cargas pasan por la molestia. Con 36 cargas, la regla al estilo de Voorhoeve coincide con el ejemplo local en los 630 pares, pero rompe alfa en 23 de los 7140 menús de tres opciones. Elegir sólo lo que nada supera deja 16 de esos menús sin elección. En los 512 modelos de tres seres y tres escenarios, morir aumenta los escenarios sin nadie exactamente en aquellos en que el ser sería el único. La prima sin límite impone seguir en 169 modelos, y en ninguno de los 64 en que otro ser sigue siempre. [Enumeración independiente](pruebas_v16.py)

## 7. Qué cambia en el estudio

**La v0.14.** Sus resultados sobre la clase valen sin transitividad: la premisa era redundante. El puente de las muertes, en cambio, sí la necesita. Sin ella, el ejemplo local cumple sus demás premisas y ningún número de dolores intensos supera a una muerte de tres unidades. [El puente de las muertes](../lean/Estudio_v14/Muerte.lean)

**La salida del menú.** Queda precisada. Es coherente con la gravedad, los pasos entre muertes y el juicio de quien sufre si la relevancia es local. Su precio es un menú del que no puede elegirse nada sin renunciar a alfa o a la elección binaria. El estudio la mantiene como hipótesis alternativa, junto al escalón y la agregación.

**La muerte como aumento del riesgo.** Se conserva como hipótesis alternativa. Con una prima finita apenas añade peso a una muerte. Con una prima sin límite, impone seguir a cualquiera que pueda ser el último.

**Lo que queda abierto.** Elegir entre las tres salidas de la v0.10, ahora con sus precios exactos.

## 8. Supuestos nuevos

El registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas de la [v0.10](estudio_v10.md#9-supuestos-nuevos), la [v0.11](estudio_v11.md#7-supuestos-nuevos), la [v0.12](estudio_v12.md#8-supuestos-nuevos), la [v0.13](estudio_v13.md#7-supuestos-nuevos), la [v0.14](estudio_v14.md#8-supuestos-nuevos) y la [v0.15](estudio_v15.md#7-supuestos-nuevos) siguen vigentes. Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Relevancia local: entre daños cercanos cuenta el número; entre alejados pasa delante el más grave | Hipótesis alternativa examinada (Voorhoeve) | [v0.16](../lean/Estudio_v16/Ejemplo.lean) | Con ella caben la gravedad, los pasos entre muertes y la prioridad de las muertes largas sin separar clases, pero no la transitividad. [`el_ejemplo_local`](../lean/Estudio_v16/Ejemplo.lean) Con una clase, la transitividad no cambia nada. [`la_clase_sin_transitividad`](../lean/Estudio_v16/Menu.lean) |
| Dos niveles son cercanos si ninguno pasa del doble del otro | Elección de representación | [v0.16](../lean/Estudio_v16/Ejemplo.lean) | Otro umbral cambia qué muertes pasan delante, no el precio. [`el_precio_de_la_prioridad`](../lean/Estudio_v16/Menu.lean) |
| Prioridad de una muerte larga: debe evitarse antes que cualquier número de un daño dado | Premisa examinada (segundo juicio de Voorhoeve) | [v0.16](../lean/Estudio_v16/Menu.lean) | Si el daño es más grave que alguna muerte más corta, hay un menú del que no puede elegirse nada con la elección binaria y alfa. [`el_precio_de_la_prioridad`](../lean/Estudio_v16/Menu.lean) Sin ella, la relevancia sólo bloquea. [`alcance_de_la_relevancia`](../lean/Estudio_v10/Gravedad.lean) |
| Alfa sólo para pares | Requisito de consistencia, debilitado | [v0.16](../lean/Estudio_v16/Menu.lean) | Basta para el resultado, y la alfa de Sen lo implica. [`sin_maximo_no_hay_eleccion`](../lean/Estudio_v16/Menu.lean) |
| Escenarios igual de probables en una lista finita | Elección de representación | [v0.16](../lean/Estudio_v16/Probabilidad.lean) | El resultado sólo usa la inclusión entre escenarios, no las probabilidades. [`la_prima_contra_quien_puede_ser_el_ultimo`](../lean/Estudio_v16/Probabilidad.lean) |
| La muerte pesa también por lo que aumenta la probabilidad de que no quede conciencia | Hipótesis alternativa propuesta en la revisión | [v0.16](estudio_v16.md) | Con una prima finita, el aumento es la probabilidad de ser el último, ínfima en un universo poblado. Con una prima sin límite, impone seguir a quien pueda ser el último. [`la_prima_contra_quien_puede_ser_el_ultimo`](../lean/Estudio_v16/Probabilidad.lean) |
| Respetar al único afectado ante perspectivas inciertas | Premisa normativa propuesta, extensión de la v0.15 | [v0.16](../lean/Estudio_v16/Probabilidad.lean) | Con un solo escenario es la premisa de la v0.15. [`la_prima_contra_el_ultimo`](../lean/Estudio_v15/Conciencia.lean) |

## 9. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Sin transitividad, la clase no cambia (v0.16) | Temkin 2012 | Temkin sostiene que quizá haya que renunciar a la transitividad de lo que es mejor considerado todo. La v0.16 muestra que eso no basta para conservar una clase de daños que impida sumar. Hace falta además que la relevancia dependa de la distancia entre los daños. |
| Relevancia local (v0.16) | Voorhoeve 2014 | Mide la relevancia frente a la pretensión más fuerte con la que se compite. Aplicada a las muertes, permite que una muerte larga pase delante de cualquier número de dolores intensos sin ir contra el juicio de quien sufre. |
| El precio de la prioridad (v0.16) | Sen 1971; Horton 2020 | Con la prioridad de una muerte larga, alfa y la elección binaria no pueden valer juntas en algún menú. Horton sostiene que ninguna forma de agregación parcial es adecuada y que hay que agregar siempre. La v0.16 no responde a su argumento: localiza el precio en la elección. |
| La muerte como aumento del riesgo (v0.16) | Parfit 1984; Wilkinson 2022 | Parfit juzga mucho peor la extinción que una catástrofe casi total, por el futuro que se pierde. Wilkinson defiende el fanatismo y sostiene que evitarlo hace depender el orden de sucesos lejanos que la elección no afecta. La v0.16 muestra lo que cuesta una prima sin límite por que haya conciencia: imponer seguir a cualquiera que pueda ser el último. |

## 10. Balance

La aportación principal es separar dos cosas que la v0.10 trataba juntas: renunciar a la transitividad y cambiar la forma de la relevancia. Lo primero no basta, porque los costes de la clase no dependían de la transitividad. Lo segundo permite que una muerte larga quede fuera de la suma sin ir contra el juicio de quien sufre. El precio pasa a la elección y es inevitable. Cada daño que deba ceder ante una muerte larga y sea más grave que alguna muerte corta forma un menú del que no puede elegirse nada sin que la elección dependa del menú o contradiga un juicio por pares. La idea de la muerte como aumento del riesgo de que no quede conciencia no explica la gravedad de cada muerte. Con una prima finita añade casi nada en un universo poblado. Con una prima sin límite, impone seguir a cualquiera que pueda ser el último.

Siguen abiertos elegir entre el escalón, el menú y la agregación, si cuentan los seres que podrían llegar a existir, elegir entre las dos lecturas de la muerte de la v0.14 y los puntos pendientes de las versiones anteriores.

## Fuentes

- Horton, J. (2020). «Aggregation, Risk, and Reductio». *Ethics* 130 (4): 514–529. [DOI](https://doi.org/10.1086/708534)
- Parfit, D. (1984). *Reasons and Persons*. Oxford: Clarendon Press, 453–454. [DOI](https://doi.org/10.1093/019824908X.001.0001)
- Sen, A. (1971). «Choice Functions and Revealed Preference». *Review of Economic Studies* 38: 307–317.
- Temkin, L. S. (2012). *Rethinking the Good: Moral Ideals and the Nature of Practical Reasoning*. Nueva York: Oxford University Press. [Reseña de R. Kraut](https://ndpr.nd.edu/reviews/rethinking-the-good-moral-ideals-and-the-nature-of-practical-reasoning/)
- Voorhoeve, A. (2014). «How Should We Aggregate Competing Claims?». *Ethics* 125 (1): 64–87. [Repositorio de la LSE](https://researchonline.lse.ac.uk/id/eprint/55883/)
- Wilkinson, H. (2022). «In Defense of Fanaticism». *Ethics* 132 (2): 445–477. [Versión del Global Priorities Institute](https://globalprioritiesinstitute.org/wp-content/uploads/Hayden-Wilkinson-In-defence-of-fanaticism-Jul-2022-1.pdf)
