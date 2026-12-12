# Estudio v0.10 · Daños de distinta gravedad

¿Puede el estudio decidir entre evitar una muerte y evitar muchas molestias leves sin sumar daños de personas distintas? **Sólo con una premisa más, y cada premisa disponible tiene un coste preciso.** Lo que el estudio ya aceptaba decide únicamente cuando una carga domina a la otra. Para ir más allá hay tres salidas. Si se admiten pequeños intercambios entre gravedades vecinas y la transitividad, bastantes molestias acaban siendo peores que una muerte, sin medir intensidades ni sumar. Si se niega eso y se conserva la transitividad, hay que admitir un escalón brusco entre dos gravedades vecinas, y las premisas no dicen dónde está. Si se renuncia a la transitividad, lo que se elige depende de qué otras opciones haya. [Demostraciones en Lean](../lean/Estudio_v10.lean)

La [v0.9](estudio_v09.md) se conserva íntegra. Esta versión trata el hueco con más efecto en los casos reales, que casi siempre enfrentan daños desiguales.

## 1. El problema

La [v0.8](estudio_v08.md) mostró cuándo cuenta el número: entre personas en la misma situación, salvar a más es mejor si se aceptan cuatro premisas. Advirtió también que daños de distinta gravedad requieren otra regla y que nada autorizaba a sumar muchas molestias leves contra una muerte. [El número](../lean/Estudio_v08/Numero.lean)

T. M. Scanlon propuso un caso célebre. Jones ha sufrido un accidente en la sala del transmisor de una cadena de televisión. Un equipo eléctrico le ha caído sobre el brazo y recibe descargas muy dolorosas. Para rescatarlo hay que apagar el transmisor quince minutos, y se está emitiendo un partido del Mundial que ven muchas personas y que durará una hora más. Esperar no agravará su lesión. Scanlon usa el caso contra la agregación: parece que hay que rescatarlo ya, por muchos que sean los espectadores. Alastair Norcross planteó la pregunta en su forma extrema: si algún número de dolores de cabeza leves puede ser peor que una muerte prematura.

**Modelo.** Una carga (n, k) significa que n personas sufren cada una un daño de gravedad k. La gravedad es una escala de orden: dice qué daño es más grave, no cuánto más. No hay medida de intensidad. La relación «peor» compara cargas y no se supone completa, de modo que dos cargas pueden quedar sin comparar. Dos premisas valen en toda la versión. *El número*: con daños iguales, más personas es peor. La v0.8 lo obtuvo de cuatro premisas; aquí se toma como punto de partida. *La gravedad*: con el mismo número de personas, un daño más grave es peor. Las demás premisas se examinan una a una.

## 2. Lo que ya se sigue

**Resultado.** Lean prueba que, con el número, la gravedad y la transitividad, una carga es peor que otra en todos los regímenes exactamente cuando la domina: tiene al menos tantas personas, cada una con un daño al menos igual de grave, y no es la misma carga. A cada persona de la carga menor le corresponde otra de la mayor con un daño igual o peor. No se suma nada: sólo se empareja, como en la regla prudente de la [v0.6](../lean/Estudio_v06/Prudencia.lean), que compara caso a caso. [Sin intercambios](../lean/Estudio_v10/Gravedad.lean)

**La relevancia sólo bloquea.** Una muerte frente a dos molestias no queda decidida en ningún sentido. El estudio, tal como estaba, no sabía comparar esos casos. Tampoco basta añadir la *relevancia*: que ningún número de daños leves sea peor que uno grave. Lean prueba que, añadida a las premisas anteriores, no fuerza ninguna comparación nueva. La relevancia impide que las molestias pesen contra la muerte, pero no hace que la muerte pese más. Para eso hace falta otra premisa, la *prioridad*: un daño grave es peor que cualquier número de daños leves. Norcross llama *Less* a su versión para la muerte y los dolores de cabeza. [Alcance de la relevancia](../lean/Estudio_v10/Gravedad.lean)

Python calcula el cierre transitivo del número y la gravedad en 18 cargas y obtiene exactamente la dominancia, 108 pares. Comprueba también que la dominancia cumple la relevancia sin dar prioridad al daño grave. [Enumeración independiente](pruebas_v10.py)

## 3. Los pequeños pasos

Norcross ordenó los daños en una sucesión: una muerte, mutilaciones, fracturas, esguinces leves y, al final, dolores de cabeza leves. Cada daño es algo menos grave que el anterior. En cada paso parece claro que bastantes daños del nivel inferior son peores que uno del superior. Larry Temkin y Stuart Rachels construyeron sucesiones parecidas.

**Premisa.** *Pequeños pasos* en un tramo de gravedades: en cada nivel del tramo, para cualquier número de daños del nivel siguiente hay un número de daños del nivel dado que es peor.

**Resultado.** Lean prueba que, con transitividad, los pequeños pasos llevan de cualquier nivel del tramo a cualquier otro más grave: para cualquier número de daños graves hay un número de daños leves que es peor. Con transitividad, ambas cosas son equivalentes. [Pequeños pasos](../lean/Estudio_v10/Gravedad.lean)

**Lectura.** El argumento no mide intensidades ni suma. Bastan juicios de orden entre vecinos y la transitividad. Por eso rechazar la comparación cardinal entre personas, como hace el estudio, no basta para impedir que las molestias superen a una muerte. Lo que lo impide es rechazar algún paso o la transitividad.

## 4. El trilema

**Resultado.** Los pequeños pasos en un tramo, la transitividad y la relevancia entre los extremos del tramo no pueden valer a la vez. No hace falta suponer que todas las cargas sean comparables. [Trilema](../lean/Estudio_v10/Gravedad.lean)

**Contramodelos.** Lean construye tres regímenes. Los tres cumplen el número y la gravedad, y cada uno cumple dos de las tres premisas entre las gravedades 1 y 3. [Cada premisa hace falta](../lean/Estudio_v10/Regimenes.lean)

| Régimen | Cómo compara | Cumple | Falla |
|---|---|---|---|
| Prioridad a lo más grave | Decide la gravedad; el número sólo desempata entre daños iguales | Transitividad y relevancia | Pequeños pasos |
| Suma ponderada | Personas por gravedad | Transitividad y pequeños pasos | Relevancia |
| Pretensiones relevantes | El número cuenta entre gravedades iguales o vecinas, y un nivel más pesa como dos personas; entre gravedades más alejadas pasa delante la más grave | Pequeños pasos y relevancia | Transitividad |

Los regímenes son modelos para probar que cada premisa hace falta, no propuestas. La suma ponderada, por ejemplo, supone medir cuánto más grave es un daño. En el tercer régimen, siete daños leves son peores que tres serios, tres serios son peores que una muerte y una muerte es peor que siete daños leves.

Python comprueba en 39 cargas que seis regímenes cumplen exactamente las premisas previstas: los tres anteriores, la dominancia y dos umbrales. Recorre también 81 regímenes con tasas fijas de intercambio entre tres gravedades. Sólo 9 son transitivos en una ventana de 180 cargas. En ellos, la tasa entre los extremos es el producto de las tasas entre vecinos. Si entre dos vecinos no hay tasa y el más grave pasa siempre delante, lo mismo ocurre entre los extremos. Ninguno tiene pasos y relevancia. En esa familia, las tasas entre vecinos fijan todas las demás, como si hubiera una medida de intensidad que nadie ha supuesto.

## 5. Primera salida: un escalón

**Resultado.** Quien conserva la transitividad y la relevancia tiene que admitir un escalón: dos gravedades vecinas y un número n de daños de la más grave tales que ningún número de daños de la menos grave es peor. No se afirma que sea mejor: pueden quedar sin comparar. Las premisas exigen el escalón, pero no lo sitúan. Para cada nivel del tramo hay un régimen con el escalón exactamente allí y pequeños pasos en todos los demás niveles. [El escalón](../lean/Estudio_v10/Gravedad.lean)

**Lectura.** Gustaf Arrhenius y Wlodek Rabinowicz llegaron a un resultado de este tipo. Si entre los extremos de una sucesión hay una diferencia radical de valor, entre algún par de vecinos tiene que haber un salto, aunque más débil que el de los extremos. Aquí ocurre lo mismo. La relevancia enfrenta un solo daño grave a cualquier número de leves, mientras que el escalón sólo garantiza n daños del nivel siguiente, y n puede ser mayor que uno. Norcross duda de que haya una ruptura así, y la juzga todavía menos verosímil lejos de la muerte. Dale Dorsey la defiende: ninguna cantidad de dolores de cabeza supera la pérdida de una vida buena, y lo funda en una concepción del bienestar.

**Hipótesis para la Estudio.** La concepción del bien del estudio sugiere dónde poner el escalón. El bien incluye la continuidad de la experiencia consciente, el bienestar, la autonomía y la integridad. Una muerte rompe la continuidad; una molestia pasajera sólo resta bienestar durante un tiempo. Si el escalón separa los daños que rompen la continuidad, la autonomía o la integridad de los que sólo restan bienestar pasajero, es una diferencia de clase y no de grado. Los teoremas muestran que hay que poner el escalón en algún sitio si se quieren la relevancia y la transitividad, no que haya que ponerlo ahí. La objeción de Norcross reaparece en la frontera: habría que mostrar que no hay daños de una y otra clase tan próximos que el salto parezca arbitrario.

## 6. Segunda salida: renunciar a la transitividad

Scanlon, Frances Kamm y Alex Voorhoeve sostienen, cada uno a su modo, que un daño menor sólo cuenta frente a daños comparables. Kamm examina cuándo un bien adicional pequeño puede decidir entre salvar a unos u otros. Voorhoeve propone agregar sólo las pretensiones relevantes, las que son lo bastante cercanas en fuerza a la más fuerte con la que compiten. Su principio explica dos juicios a la vez: salvar a muchos de quedar postrados para siempre antes que a uno de la muerte, y salvar a uno de la muerte antes que evitar un daño muy leve a una multitud. Así se conservan los pequeños pasos y la relevancia, y se renuncia a la transitividad.

**Resultado.** Si la comparación forma un ciclo entre tres opciones, ninguna puede elegirse del menú completo sin romper una de dos condiciones. *Elección binaria*: de un par no se elige la opción superada. *Alfa*, de Amartya Sen: lo que se elige de un menú se elige también de cualquier menú menor que lo contenga. [Elegir en un ciclo](../lean/Estudio_v10/Menu.lean)

**Ejemplo.** Se puede salvar de la muerte a una persona, de un daño serio a tres o de un daño leve a siete. Se prefiere salvar al grupo cuya carga sería peor. Con las pretensiones relevantes, salvar a las tres supera a salvar a la una, salvar a las siete supera a salvar a las tres y salvar a la una supera a salvar a las siete. Ninguna de las tres opciones puede elegirse respetando ambas condiciones. [Rescate en ciclo](../lean/Estudio_v10/Menu.lean)

Python ensaya una regla al estilo de Voorhoeve, que mide la relevancia frente al daño más grave del menú. De los tres grupos salva al de tres; de ese grupo y el de siete, salva al de siete. Rompe alfa: lo que elige del menú completo no lo elige del menor. Entre dos grupos coincide con el régimen de Lean en 741 pares. Python comprueba también que, con tres y cuatro opciones, admiten una elección consistente exactamente los torneos sin ciclos: 6 de 8 y 24 de 64. Con tres opciones lo confirma una búsqueda entre las 189 funciones de elección de cada torneo.

**Lectura.** El coste de esta salida es que la elección depende del menú. Que haya que salvar a las siete personas depende de si la persona que va a morir también está en juego. Temkin y Rachels aceptan renunciar a la transitividad. Norcross la considera demasiado arraigada para abandonarla. El estudio puede adoptar esta salida sin contradicción, pero tendría que explicar por qué una opción ausente cambia lo que se debe a los presentes.

## 7. Tercera salida: dejar que las molestias cuenten

Quien acepta los pequeños pasos y la transitividad renuncia a la relevancia. Norcross elige esta salida: concluye que el compromiso del consecuencialismo con sacrificar una vida para evitar bastantes dolores de cabeza no es un golpe decisivo contra la teoría. El coste es el caso de Jones: con bastantes espectadores, habría que esperar.

Para el estudio el coste es mayor. La v0.8 probó que sumar el eco de un acto al daño directo impone a los afectados la opción que les perjudica. Esta versión añade que renunciar a las sumas no basta para evitarlo. Con pequeños pasos y transitividad, un eco formado por muchos daños menores puede superar a un daño directo grave sin sumar nada. Quien quiera mantener la advertencia de la v0.8 necesita la relevancia y, con ella, una de las dos salidas anteriores. [El eco](../lean/Estudio_v08/Imaginario.lean)

## 8. Lo que la comparación no decide

Estos resultados dicen qué carga es peor. No dicen que evitar la peor sea obligatorio: el registro mantiene pendiente que lo mejor sea debido. Tampoco dan permiso para imponer a alguien un daño menor con el fin de evitar otro mayor a otros. Asumir un mal menor no da derecho a imponerlo, y los medios siguen limitados por N3–N5 y por el [principio de no agresión](../lean/Estudio_v07/NoAgresion.lean). Los casos examinados son rescates: quien decide reparte una ayuda que no alcanza para todos y no daña a nadie para prestarla.

El [mal menor](../lean/Estudio_v08/MalMenor.lean) de la v0.8 compara opciones que dejan daños distintos. Con sólo el número, la gravedad y la transitividad, puede declarar menor un mal únicamente cuando el otro lo domina.

## 9. Supuestos nuevos

El [registro de la v0.9](estudio_v09.md#7-registro-de-supuestos) sigue vigente. Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Gravedad como escala de orden, sin medida de intensidad; en cada carga todos sufren el mismo daño | Elección de representación | [v0.10](../lean/Estudio_v10/Gravedad.lean) | Con pesos por gravedad, la suma ponderada cumple pasos y transitividad e incumple la relevancia. [`cada_premisa_del_trilema_hace_falta`](../lean/Estudio_v10/Regimenes.lean) |
| Gravedad: con el mismo número de personas, un daño más grave es peor | Definición de la escala | [v0.10](../lean/Estudio_v10/Gravedad.lean) | — |
| Transitividad de «peor» | Requisito de racionalidad examinado | [v0.10](../lean/Estudio_v10/Gravedad.lean) | Sin ella caben pasos y relevancia, pero con un ciclo ningún rescate se elige del menú completo respetando la elección binaria y alfa. [`rescate_en_ciclo`](../lean/Estudio_v10/Menu.lean) |
| Pequeños pasos entre gravedades vecinas | Premisa examinada (Norcross, Temkin) | [v0.10](../lean/Estudio_v10/Gravedad.lean) | Con transitividad equivale a que bastantes daños leves superen a cualquier número de graves. [`con_transitividad_pasos_es_agregar`](../lean/Estudio_v10/Gravedad.lean) |
| Relevancia: ningún número de daños leves es peor que uno grave | Premisa examinada (Scanlon, Kamm, Voorhoeve) | [v0.10](../lean/Estudio_v10/Gravedad.lean) | Sola no fuerza ninguna comparación nueva. [`alcance_de_la_relevancia`](../lean/Estudio_v10/Gravedad.lean) Con transitividad exige un escalón. [`hay_un_escalon`](../lean/Estudio_v10/Gravedad.lean) |
| Prioridad: un daño grave es peor que cualquier número de leves | Premisa examinada (Norcross, Dorsey) | [v0.10](estudio_v10.md) | La relevancia no la implica: la dominancia cumple la primera sin la segunda. [`alcance_de_la_relevancia`](../lean/Estudio_v10/Gravedad.lean) |
| Escalón, intransitividad o agregación | Hipótesis alternativas | [v0.10](../lean/Estudio_v10/Gravedad.lean) | Cada salida conserva dos de las tres premisas del trilema y no puede conservar las tres. [`trilema_de_la_gravedad`](../lean/Estudio_v10/Gravedad.lean) |
| El escalón separa los daños a la continuidad, la autonomía o la integridad de los que sólo restan bienestar pasajero | Hipótesis | [v0.10](estudio_v10.md) | Las premisas admiten el escalón en cualquier nivel. [`el_escalon_puede_estar_en_cualquier_nivel`](../lean/Estudio_v10/Gravedad.lean) |
| Elección binaria y alfa de Sen | Requisitos de consistencia en la elección | [v0.10](../lean/Estudio_v10/Menu.lean) | Con un ciclo, ninguna opción se elige del menú completo. [`ciclo_sin_eleccion_consistente`](../lean/Estudio_v10/Menu.lean) |

## 10. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Sin intercambios, sólo dominancia (v0.10) | Scanlon, *What We Owe to Each Other*, cap. 5 | El caso de Jones enfrenta un daño serio a muchas molestias. Las premisas comunes no lo deciden en ningún sentido. |
| Pequeños pasos (v0.10) | Norcross 1997; Temkin 1996; Rachels 1998 | Construyen sucesiones de daños con pasos pequeños. Norcross conserva la transitividad y acepta que bastantes dolores de cabeza superen a una muerte. Temkin y Rachels renuncian a la transitividad. |
| Escalón (v0.10) | Arrhenius y Rabinowicz 2005; Dorsey 2009 | Arrhenius y Rabinowicz muestran que una diferencia radical entre los extremos de una sucesión exige un salto entre vecinos, aunque más débil. Dorsey defiende que ninguna cantidad de dolores de cabeza supera la pérdida de una vida buena. |
| Relevancia y menú (v0.10) | Scanlon; Kamm, «Are There Irrelevant Utilities?»; Voorhoeve 2014 | Agregar sólo las pretensiones relevantes conserva pasos y relevancia. La v0.10 muestra que el precio es la dependencia del menú. |
| Elegir en un ciclo (v0.10) | Sen 1971 | La condición alfa pide que lo elegido de un menú se elija de cualquier menú menor que lo contenga. Con un ciclo no puede cumplirse junto con la elección binaria. |

## 11. Balance

La aportación principal es un mapa exacto de la comparación entre daños de distinta gravedad. Lo que el estudio ya aceptaba sólo decide la dominancia. La relevancia sola bloquea, pero no decide. Para sostener que ningún número de molestias supera a una muerte hay que pagar uno de dos precios: un escalón que las premisas no sitúan o una elección que depende del menú. Quien no paga ninguno acaba aceptando que bastantes molestias superan a una muerte, y llega ahí sin medir intensidades ni sumar. El estudio mantiene las tres salidas como hipótesis alternativas. Su concepción del bien sugiere dónde poner el escalón, pero no lo prueba.

Quedan abiertos la justificación del escalón como diferencia de clase, si es aceptable que la elección dependa del menú y la comparación de cargas mixtas, en las que cada persona sufre un daño distinto. También siguen abiertos los puntos que la [v0.8](estudio_v08.md) y la [v0.9](estudio_v09.md) dejaron pendientes.

## Fuentes

- Scanlon, T. M. (1998). *What We Owe to Each Other*. Cambridge (Mass.): Harvard University Press, 229–241; el caso de Jones, en la p. 235. [Cita del caso](https://crookedtimber.org/2006/07/03/philosophers-and-the-world-cup/)
- Kamm, F. M. (1993). «Are There Irrelevant Utilities?». En *Morality, Mortality*, vol. I. Nueva York: Oxford University Press; pp. 144–164 en la reimpresión de 1998. [Ficha](https://stafforini.com/works/kamm-1998-are-there-irrelevant/)
- Voorhoeve, A. (2014). «How Should We Aggregate Competing Claims?». *Ethics* 125 (1): 64–87. [Repositorio de la LSE](https://researchonline.lse.ac.uk/id/eprint/55883/)
- Norcross, A. (1997). «Comparing Harms: Headaches and Human Lives». *Philosophy & Public Affairs* 26 (2): 135–167. [Texto](https://spot.colorado.edu/~norcross/Comparingharms.pdf)
- Temkin, L. S. (1996). «A Continuum Argument for Intransitivity». *Philosophy & Public Affairs* 25: 175–210.
- Rachels, S. (1998). «Counterexamples to the Transitivity of *Better Than*». *Australasian Journal of Philosophy* 76 (1): 71–83. [Ficha](https://stafforini.com/works/rachels-1998-counterexamples-transitivity-better/)
- Arrhenius, G. y Rabinowicz, W. (2005). «Millian Superiorities». *Utilitas* 17 (2): 127–146. [Ficha](https://lup.lub.lu.se/record/776935)
- Dorsey, D. (2009). «Headaches, Lives and Value». *Utilitas* 21 (1): 36–58. [Ficha](https://ideas.repec.org/a/cup/utilit/v21y2009i01p36-58_00.html)
- Sen, A. (1971). «Choice Functions and Revealed Preference». *Review of Economic Studies* 38: 307–317.
