# Estudio v0.15 · ¿Vale algo que haya conciencia?

Al mantener con vida a un ser consciente, el universo conserva la propiedad de contener conciencia. ¿Añade eso algo? **Por sí misma, esa propiedad no añade nada. Que haya conciencia sólo vale a través de quienes la tienen.** Darle un valor propio y sin límite tiene dos costes que Lean comprueba. Lo que se debe a alguien pasa a depender de seres a los que ninguna opción afecta, por ejemplo de que haya vida consciente en otra galaxia. Y el valor puede ir contra el juicio del último ser consciente. La versión examina también una tesis propuesta durante la revisión: el valor de la conciencia, como el de la muerte de un ser consciente, tendería a infinito por el cúmulo de circunstancias que exige su existencia. Si sólo tiende a infinito, no impide sumar, porque bastantes daños menores superan a cada muerte. Si es infinito, ningún daño que no sea una muerte puede ser más grave que la muerte más corta, y eso choca con el juicio de quien sufre. [Demostraciones en Lean](../lean/Estudio_v15.lean)

La [v0.14](estudio_v14.md) se conserva íntegra. Esta versión distingue dos lecturas del bien del estudio y precisa una definición.

## 1. El problema

La [v0.4](estudio_v04.md) propone que «el bien preserve y mejore la experiencia consciente del universo». La frase admite dos lecturas. En la primera, el universo es el lugar: cuenta la experiencia de los seres que hay en él. En la segunda, el universo es el portador: vale que el universo contenga conciencia.

La v0.4 ya descartó parte de la segunda lectura: «No se afirma que la conciencia sea la finalidad cósmica ni que el universo sea un sujeto consciente». Dejó abierto, en cambio, el caso del universo sin conciencia. Un universo sin experiencias y otro con experiencias felices empatan si sólo se cuenta el sufrimiento, y la teoría debía explicar qué los distingue. La [v0.6](estudio_v06.md) respondió con los bienes de cada sujeto. Su premisa N1 cuenta a favor de preservar «la continuidad deseada».

Esta versión pregunta si la segunda lectura añade algo a la primera. Examina después si puede haber un deseo de que haya conciencia sin conciencia y, por último, la tesis del valor infinito.

## 2. Una prima por que haya conciencia

**Modelo.** Una opción asigna a cada ser un destino. Con algunos destinos, el ser sigue consciente después de la elección. En una opción hay conciencia si alguien sigue consciente. Una *prima* da valor a que haya conciencia, por encima de la comparación habitual de las cargas. La prima no tiene límite si una opción en la que queda alguien es siempre mejor que otra en la que no queda nadie. [Conciencia](../lean/Estudio_v15/Conciencia.lean)

**Resultado.** Lo que dependa sólo de que haya conciencia no distingue dos opciones en las que queda alguien. Por tanto, la prima sólo actúa cuando una de las opciones deja el universo sin nadie, y sólo puede añadir peso a la muerte del último. Es un resultado definicional. [Sólo cuenta quedarse sin nadie](../lean/Estudio_v15/Conciencia.lean)

**Premisa.** *No depender de ajenos*: si un ser tiene el mismo destino en las dos opciones, cambiárselo en ambas no cambia cuál es mejor. Lo que se debe a quienes están en juego no depende de quien no lo está. Es una forma de la consideración imparcial de la Estudio.

**Resultado.** Supongamos una prima sin límite y que, cuando queda alguien en las dos opciones, se compara como siempre. Basta entonces un conflicto para que la elección dependa de un ser al que ninguna de las dos opciones afecta. [El ser lejano](../lean/Estudio_v15/Conciencia.lean)

**Ejemplo.** Hay tres seres. En una opción, x vive una unidad más de futuro y w sufre un dolor intenso antes de morir. En la otra, x muere y w muere sin dolor. Como en la v0.14, para quien los sufre el dolor intenso es más grave que perder esa unidad. Un tercer ser, z, tiene el mismo destino en las dos opciones. Si z sigue consciente, es mejor ahorrarle el dolor a w. Si z no sigue, la prima prefiere que x siga, porque sólo así queda alguien. Lean comprueba los dos veredictos. [El ejemplo del ser lejano](../lean/Estudio_v15/Ejemplo.lean)

**Lectura.** z puede estar en otra galaxia. Con la prima, lo que se debe a x y a w depende de que exista una vida consciente que nadie conoce y que la elección no toca. Guy Kahane acepta esa dependencia para la importancia cósmica. Si estamos solos, quizá seamos lo único con valor intrínseco en el cosmos. Si hay otros seres, nuestra importancia se diluye. Pero una cosa es la importancia cósmica y otra lo que se le debe a una persona.

**Premisa.** *Respetar al único afectado*: si dos opciones sólo difieren en el destino de un ser, y él prefiere el que le da la segunda, la primera no es mejor. Es la premisa N1 de la v0.6, que cuenta la continuidad deseada, unida al juicio de quien sufre.

**Resultado.** Supongamos una prima sin límite. Si sólo queda un ser y prefiere morir antes que seguir como está, la opción en la que sigue es mejor, aunque nadie más resulte afectado. [El último](../lean/Estudio_v15/Conciencia.lean) En el ejemplo, x es el último, está en agonía y para él morir es menos grave. La prima prefiere que siga. [El ejemplo del ser lejano](../lean/Estudio_v15/Ejemplo.lean)

**Lectura.** A la prima le da igual cómo sea la experiencia: una agonía constante también hace que el universo contenga conciencia. Andrew Y. Lee defiende que la conciencia por sí sola es neutra, ni buena ni mala. Y aunque la prima tuviera peso, no daría derecho a imponer al último que siga. Asumir un mal menor no da derecho a imponerlo. [Necesidad y veto](../lean/Estudio_v06/Justicia.lean)

**Lo que sí pesa.** Samuel Scheffler sostiene que buena parte de lo que valoramos depende de que la humanidad siga después de nuestra muerte. Lo muestra con un escenario en el que nadie puede tener hijos. Ningún vivo muere antes por ello, pero muchas actividades pierden su sentido. La extinción daña así a los vivos, a través de sus proyectos y de la continuidad que desean. Ese daño ya cabe en N1 y no necesita ninguna prima.

## 3. El deseo y el tiempo

**El deseo sentido.** La [v0.7](estudio_v07.md) probó que el acto consciente de negar que haya experiencias es ya una experiencia. La prueba vale para cualquier acto consciente y, por tanto, también para el deseo. Un deseo sentido de que haya conciencia se cumple al ocurrir. [La negación consciente como testigo](../lean/Estudio_v07/Fundamentos.lean)

**Resultado.** Lean prueba tres cosas. Primera: desde que hubo una experiencia, siempre será verdad que la hubo. Segunda: hay un modelo con experiencia en un solo instante. En él, todo deseo sentido es una experiencia y hay un deseo de que haya conciencia, pero no hubo experiencia antes ni la habrá después. Tercera: una orientación hacia un fin puede darse sin ninguna experiencia. [El deseo y el tiempo](../lean/Estudio_v15/Conciencia.lean)

**Lectura.** De que ahora haya conciencia, o de que alguien la desee, no se sigue que la haya habido siempre ni que vaya a seguir habiéndola. La v0.7 lo probó para mundos posibles, y el modelo lo muestra para instantes. Para concluir que la conciencia ha existido siempre hace falta otra premisa: que lo que no siente no puede producir lo que siente. John Locke la usó para concluir que existe desde siempre un ser pensante. Thomas Nagel y Galen Strawson parten de una premisa parecida para defender que la conciencia, o algo semejante, está en la materia desde el principio. Esa premisa no se sigue de la imposibilidad de desear la conciencia sin tenerla, y el estudio no la necesita. La v0.7 recordaba además que el hecho de que ocurra experiencia no establece un deber de que continúe.

**Cómo pudo surgir.** Que la conciencia no pueda desearse antes de existir sólo descarta que surgiera porque algo sin conciencia la quería. Pudo surgir sin que nadie la deseara, como surgió la vida. Simona Ginsburg y Eva Jablonka sitúan su aparición hace algo más de 500 millones de años, ligada a una forma de aprendizaje por asociación que llaman ilimitada. Queda sin explicar por qué ciertos procesos se sienten, lo que David Chalmers llamó el problema difícil. Un deseo previo no llena ese hueco. Si se siente, ya es conciencia. Si no se siente, es una tendencia, como una ley de la naturaleza.

**Precisión.** La v0.4 define el deseo como «orientación motivacional hacia una situación posible». La definición no exige sentir, y el modelo muestra que una orientación puede darse sin experiencia. En N1, el deseo que cuenta es el que siente el propio sujeto. La v0.15 lo fija así. Una orientación que nadie siente, si se frustra, no afecta a ninguna experiencia. Según la v0.4, «si una diferencia jamás afecta a ninguna experiencia ni a sus condiciones relevantes, carece de relevancia».

## 4. ¿Un valor infinito?

**Tesis examinada.** El valor de la conciencia sería semejante al de la muerte de un ser consciente y tendería a infinito, dado el cúmulo de circunstancias que exige su existencia.

**La improbabilidad.** Este argumento no se formaliza y tiene tres dificultades. Todo estado concreto es improbable: también una disposición particular de granos de arena exige un cúmulo de circunstancias. Además, una vida de agonía exige las mismas circunstancias que una vida feliz, de modo que la improbabilidad no da el signo del valor. Lo que sí indica es que una pérdida es difícil de reponer. Pero la [v0.12](estudio_v12.md) ya trata la muerte como un daño que no admite compensación, y la v0.14 mostró que, si la muerte pesa por el futuro que quita, no admitir compensación no equivale a pesar infinito.

**Tender a infinito.** La tesis admite dos sentidos. En el primero, el peso de la muerte crece sin límite con el futuro que quita, pero cada muerte pesa una cantidad finita.

**Resultado.** Lean construye un régimen así con una suma de niveles. Cumple la transitividad, el número, la gravedad y los pasos entre muertes. Cualquier daño, en número suficiente, supera a cualquier número de muertes, y ningún número fijo de un mismo daño supera a todas las muertes. Es un modelo para probar que el sentido es coherente, no una propuesta. [Tender a infinito es sumar](../lean/Estudio_v15/Ejemplo.lean)

**Lectura.** Tender a infinito no impide sumar. Sólo hace crecer el número necesario. En el ejemplo, superar una muerte que quita una unidad de futuro requiere 4 molestias, y una que quita diez, 31.

**Ser infinito.** En el segundo sentido, cada muerte pesa más que cualquier número de daños que no son muertes. Es la relevancia de clase de la [v0.11](estudio_v11.md) aplicada a la clase de las muertes. La v0.11 prueba que entonces ningún daño que no sea una muerte puede ser más grave que una muerte. [Separación necesaria](../lean/Estudio_v11/Clase.lean)

**Resultado.** Tómese el ejemplo de la v0.14. Si el dolor intenso es más grave que la muerte más corta, ningún régimen con gravedad hace que cada muerte pese infinito. Si toda muerte es más grave que cualquier daño pasajero, sí hay un régimen así, con transitividad, número y pasos entre muertes. [Ser infinito exige separar](../lean/Estudio_v15/Ejemplo.lean)

**Lectura.** Si se consideran muertes que quitan un minuto, el valor infinito de cada muerte exige que perder ese minuto sea más grave que cualquier dolor. Esto choca con el juicio de quien sufre, porque hay quien prefiere vivir algo menos antes que pasar un tiempo de dolor insoportable. En su forma, la tesis coincide con la lectura de Harris de la v0.14, que pone toda muerte de quien quiere vivir en la clase alta. Hereda también su primer coste.

**La conciencia del universo.** Si el valor de que haya conciencia es como el de una muerte, y es infinito, la prima no tiene límite y valen los dos resultados de la sección 2.

## 5. Enumeraciones

Python recorre las 64 opciones del ejemplo de los tres seres y sus 4096 pares. Cuando queda alguien en las dos opciones, la prima no cambia ningún veredicto. Sin prima, cambiar el destino de z, igual en las dos opciones, no cambia ningún veredicto; con prima, lo cambia en 384 casos. Sin prima, ninguna opción sale mejor contra el juicio del único afectado; con prima, 24. En 81 historias de cuatro instantes en las que todo deseo sentido es una experiencia, 65 tienen algún deseo, y en todas hay experiencia cuando el deseo ocurre. En 19 de ellas no la había en el primer instante, y en 13 no la hay después del último deseo. Con la suma de niveles, superar a una muerte de 1 a 10 unidades requiere entre 4 y 31 molestias, o entre 1 y 8 dolores intensos, y ningún número fijo de molestias hasta 100 supera a todas las muertes. Si el dolor intenso es más grave que la muerte más corta, el régimen que decide primero si hay una muerte cumple la relevancia pero incumple la gravedad. Si no lo es, cumple todas las premisas. [Enumeración independiente](pruebas_v15.py)

## 6. Qué cambia en el estudio

**La lectura del bien.** La frase de la v0.4 se lee en el primer sentido: el bien preserva y mejora la experiencia consciente de los seres del universo. Que haya conciencia no es un bien añadido. Es lo que ya hacía la v0.6.

**El deseo.** En N1, la continuidad deseada es la que desea, y lo siente, el propio sujeto.

**Hipótesis alternativas.** La prima por que haya conciencia y el valor infinito de la conciencia se conservan como hipótesis alternativas, con los costes que muestran los resultados.

**La v0.14.** Sus conclusiones no cambian. Si el valor de la muerte sólo tiende a infinito, el estudio queda en la salida de Norcross de la [v0.10](estudio_v10.md): bastantes daños menores superan a una muerte. Si es infinito, queda la lectura de Harris, con su coste.

**Lo que queda abierto.** La cuestión de fondo no es la propiedad del universo, sino si cuentan los seres que podrían llegar a existir. La v0.4 sólo dijo que la continuidad no debe confundirse con «maximizar sin límite el número de conciencias o su duración».

## 7. Supuestos nuevos

El registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas de la [v0.10](estudio_v10.md#9-supuestos-nuevos), la [v0.11](estudio_v11.md#7-supuestos-nuevos), la [v0.12](estudio_v12.md#8-supuestos-nuevos), la [v0.13](estudio_v13.md#7-supuestos-nuevos) y la [v0.14](estudio_v14.md#8-supuestos-nuevos) siguen vigentes. Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Que haya conciencia vale por sí mismo, sin límite | Hipótesis alternativa examinada | [v0.15](estudio_v15.md) | Con un conflicto, la elección depende de un ser al que ninguna opción afecta. [`la_prima_depende_de_ajenos`](../lean/Estudio_v15/Conciencia.lean) Si sólo queda un ser que prefiere morir, va contra su juicio. [`la_prima_contra_el_ultimo`](../lean/Estudio_v15/Conciencia.lean) |
| Cuando queda alguien en las dos opciones, se compara como siempre | Elección de representación | [v0.15](../lean/Estudio_v15/Conciencia.lean) | Lo que depende sólo de que haya conciencia no distingue esas opciones. [`solo_cuenta_quedarse_sin_nadie`](../lean/Estudio_v15/Conciencia.lean) |
| No depender de ajenos | Premisa normativa propuesta | [v0.15](../lean/Estudio_v15/Conciencia.lean) | Con la prima falla en el ejemplo; sin ella, la suma de niveles la cumple en todos los casos enumerados. [`el_ejemplo_del_ser_lejano`](../lean/Estudio_v15/Ejemplo.lean) |
| Respetar al único afectado | Premisa normativa propuesta, a partir de N1 y del juicio de quien sufre | [v0.15](../lean/Estudio_v15/Conciencia.lean) | Con una prima sin límite falla. [`la_prima_contra_el_ultimo`](../lean/Estudio_v15/Conciencia.lean) |
| El deseo que cuenta en N1 es el que siente el sujeto | Precisión de una definición de la v0.4 | [v0.15](estudio_v15.md) | Con la definición de la v0.4, una orientación sin ninguna experiencia sería un deseo. [`el_deseo_y_el_tiempo`](../lean/Estudio_v15/Conciencia.lean) |
| El valor de la conciencia, como el de una muerte, tiende a infinito | Hipótesis alternativa propuesta en la revisión | [v0.15](estudio_v15.md) | Si sólo tiende a infinito, se suma. [`tender_a_infinito_es_sumar`](../lean/Estudio_v15/Ejemplo.lean) Si es infinito, ningún daño que no sea una muerte puede ser más grave que una muerte. [`ser_infinito_exige_separar`](../lean/Estudio_v15/Ejemplo.lean) |
| La improbabilidad de una existencia le da valor | Argumento no formalizado | [v0.15](estudio_v15.md) | — |

## 8. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| El ser lejano (v0.15) | Kahane 2014 | Kahane sostiene que, si estamos solos, quizá seamos lo único con valor intrínseco en el cosmos, y que si hay otros seres nuestra importancia se diluye. Acepta que la importancia cósmica dependa de lo que no sabemos. La v0.15 muestra qué ocurre si esa dependencia entra en lo que se debe a cada uno. |
| El último (v0.15) | Lee 2019 | Lee defiende que la conciencia por sí sola no es buena ni mala. Si tiene razón, la prima no tiene objeto. Si no la tiene, la v0.15 muestra lo que cuesta. |
| Lo que sí pesa (v0.15) | Scheffler 2013 | Buena parte de lo que valoramos depende de que la humanidad siga después de nosotros. Es un daño a los vivos, que N1 recoge sin prima. |
| El deseo y el tiempo (v0.15) | Locke 1690; Nagel 1979; Strawson 2006 | Pasar de que haya conciencia a que la haya habido siempre exige la premisa de que lo que no siente no puede producir lo que siente. Locke concluye con ella que existe desde siempre un ser pensante. Nagel y Strawson parten de una premisa parecida para defender que algo semejante a la conciencia está en la materia. |
| Cómo pudo surgir (v0.15) | Chalmers 1995; Ginsburg y Jablonka 2019 | La evolución puede explicar cuándo apareció la conciencia y por qué se extendió. Por qué ciertos procesos se sienten sigue sin explicar. |

## 9. Balance

La aportación principal es separar dos lecturas del bien de la Estudio. En la que el estudio ya seguía, cuenta la experiencia de los seres del universo. En la otra, cuenta que el universo contenga conciencia. La segunda lectura sólo puede pesar cuando una opción deja el universo sin nadie. Si pesa sin límite, lo que se debe a alguien depende de seres a los que la elección no afecta, y el último ser consciente puede quedar obligado a seguir en contra de su juicio. La versión precisa además que el deseo que cuenta en N1 es el que se siente, y prueba que de la conciencia presente no se sigue que haya existido siempre. La tesis del valor infinito se divide en dos. Si el valor sólo tiende a infinito, no impide sumar. Si es infinito, ningún dolor puede ser más grave que la muerte más corta. El estudio mantiene ambas variantes como hipótesis alternativas.

Siguen abiertos si cuentan los seres que podrían llegar a existir, elegir entre las dos lecturas de la muerte de la v0.14, decidir si es aceptable que la elección dependa del menú y los puntos pendientes de las versiones anteriores.

## Fuentes

- Kahane, G. (2014). «Our Cosmic Insignificance». *Noûs* 48 (4): 745–772. [Texto](https://pmc.ncbi.nlm.nih.gov/articles/PMC4340547/)
- Lee, A. Y. (2019). «Is consciousness intrinsically valuable?». *Philosophical Studies* 176: 655–671. [Ficha en PhilArchive](https://philarchive.org/rec/LEEICI)
- Scheffler, S. (2013). *Death and the Afterlife*. Ed. de N. Kolodny. Nueva York: Oxford University Press. [Reseña de T. Nagel](https://www.nybooks.com/articles/2014/01/09/thomas-nagel-after-youve-gone/)
- Locke, J. (1690). *An Essay Concerning Human Understanding*, libro IV, cap. 10. Exposición en Uzgalis, W., «John Locke», suplemento, *Stanford Encyclopedia of Philosophy*. [Suplemento](https://plato.stanford.edu/entries/locke/supplement.html)
- Nagel, T. (1979) y Strawson, G. (2006). Exposición en Goff, P., Seager, W. y Allen-Hermanson, S., «Panpsychism», *Stanford Encyclopedia of Philosophy*, § 3.1. [Entrada](https://plato.stanford.edu/entries/panpsychism/)
- Chalmers, D. J. (1995). «Facing Up to the Problem of Consciousness». *Journal of Consciousness Studies* 2 (3): 200–219. [Texto](https://consc.net/papers/facing.html)
- Ginsburg, S. y Jablonka, E. (2019). *The Evolution of the Sensitive Soul: Learning and the Origins of Consciousness*. Cambridge (Mass.): MIT Press. Reseña de J. Birch, *Acta Biotheoretica* 68 (2020): 287–294. [Reseña](https://researchonline.lse.ac.uk/id/eprint/101649)
