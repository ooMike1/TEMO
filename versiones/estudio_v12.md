# Estudio v0.12 · ¿Justifica la reparación el escalón?

¿Puede la reparación explicar por qué una diferencia de clase impide sumar daños? **Sólo hasta donde llega la compensación.** Supongamos que todos los afectados por los daños menores pueden quedar compensados del todo y que quien muere no. Entonces salvar a éste y compensar a aquéllos no deja a nadie con una pérdida sin compensar. Esta razón no exige comparar a unas personas con otras y sitúa el escalón entre dejar a alguien sin compensar y no dejar a nadie. Pero tiene tres límites. Exige que un daño más grave nunca sea más fácil de compensar. Sólo llega hasta donde llegan los medios, y su alcance es menor precisamente cerca de la frontera. Y si lo vivido durante el daño no puede compensarse, no llega a ninguna parte. Más allá de ese alcance, la compensación no decide nada y el problema de la v0.10 reaparece completo. [Demostraciones en Lean](../lean/Estudio_v12.lean)

La [v0.11](estudio_v11.md) se conserva íntegra. Esta versión examina la premisa candidata que aquélla dejó abierta.

## 1. El problema

La v0.11 probó que una clase puede fijar el escalón de la v0.10 si se cumplen dos condiciones. Ningún daño de la clase baja debe ser más grave que uno de la alta, y la clase tiene que impedir sumar. La segunda es una premisa propia, que no se sigue de que haya clases. La v0.11 propuso como razón la reparación y advirtió que la reparación también admite grados. [La clase no bloquea por sí sola](../lean/Estudio_v11/Clase.lean)

La idea enlaza con una objeción clásica a la suma. Dentro de una vida, una pérdida puede compensarse con una ganancia de la misma persona. Entre vidas distintas no ocurre así. John Rawls reprocha al utilitarismo clásico que extienda a toda la sociedad el principio de elección válido para una sola persona, sin tomar en serio la distinción entre personas. Robert Nozick añade que no hay una entidad social que soporte un sacrificio por su propio bien. Sólo hay personas distintas, cada una con su propia vida. Si el daño de los muchos puede compensarse en sus propias vidas y el del uno no, la asimetría tiene una base.

**Modelo.** Se conservan los tipos de daño de la v0.11, su gravedad transitiva y no necesariamente completa, y las premisas de número, gravedad y transitividad. Se añade la *capacidad de compensar*: cuántos daños de cada tipo puede compensar del todo, con sus medios, quien elige. Es un número natural, porque los medios son finitos. Compensar del todo es dejar a la persona, a su propio juicio, no peor que si no hubiera sufrido el daño. La capacidad es nula en tres casos: si el daño no admite compensación, como la muerte; si lo vivido durante el daño no puede compensarse; o si faltan medios. La premisa nueva es la *compensación*. Si todos los afectados por una carga pueden quedar compensados del todo, esa carga no es peor que otra que deja a alguien sin compensar. [Reparación](../lean/Estudio_v12/Reparacion.lean)

## 2. Tres sentidos de reparar

Reparar puede significar tres cosas, y sólo una da una razón.

**Recuperarse.** El daño pasa y la persona sigue con su vida. Pero lo vivido mientras duró no se devuelve: el dolor ya se sintió y el tiempo sin decidir ya pasó. Si eso cuenta como pérdida y nadie lo compensa, todos los afectados quedan con algo sin compensar. La capacidad es nula y la premisa no impide sumar nada.

**Compensar.** Alguien añade bienes que, a juicio de la persona, la dejan como si no hubiera sufrido el daño, incluido lo que vivió mientras duró. Así no queda pérdida, pero compensar cuesta y sólo llega hasta donde llegan los medios de quien compensa.

**Ser reparable en principio.** Existe una compensación posible, pero nadie la da. La víctima se queda sin compensar igual que si su daño fuera irreparable. Por eso este sentido no da ninguna razón: en los hechos, la capacidad es nula.

Sólo el segundo sentido sirve. Las secciones siguientes lo examinan.

## 3. La compensación exige monotonía

**Resultado.** Si se admiten la gravedad y la compensación, un daño más grave nunca puede ser más fácil de compensar que uno menos grave. Supongamos que lo fuera, y tomemos tantas personas como daños del tipo más grave pueden compensarse. La gravedad haría peor la carga del daño más grave y la compensación lo prohibiría. A la inversa, con esta monotonía existe un régimen que cumple el número, la gravedad, la transitividad y la compensación. Primero decide si queda alguien sin compensar, después el número y, a igual número, la gravedad. Lean prueba la equivalencia para cualquier gravedad transitiva, completa o no. [Alcance de la compensación](../lean/Estudio_v12/Reparacion.lean)

Python recorre las 19 y 219 gravedades transitivas sobre tres y cuatro tipos de daño, con todas las capacidades de 0 a 2. De los 513 y 17.739 pares de gravedad y capacidad, 279 y 6.357 son monótonos. En todos, el régimen que decide primero la compensación cumple las cuatro premisas exactamente cuando hay monotonía. [Enumeración independiente](pruebas_v12.py)

**Lectura.** La gravedad compara los daños tal como se sufren, y la compensación compara lo que queda después. Sólo encajan si un daño más grave nunca cuesta menos de compensar. Esta condición cumple el papel de la separación de la v0.11 y la implica: si hay monotonía, la clase de los daños sin compensación posible queda separada. Si la monotonía falla, queda otra salida: juzgar la gravedad después de compensar. La condición desaparece entonces, pero lo que queda sin compensar vuelve a compararse con las premisas de la v0.10.

## 4. El ejemplo de la v0.11

**Ejemplo.** Retomemos los cuatro daños de la v0.11: una molestia, una restricción breve de la capacidad de decidir, un dolor intenso pasajero y la muerte. Supongamos que la restricción breve no puede compensarse con otros bienes y el dolor intenso sí. Con la gravedad completa, la monotonía falla, porque el dolor es más grave y además más fácil de compensar. Ningún régimen cumple entonces las cuatro premisas. Si el dolor intenso y la restricción breve no se comparan, la monotonía se cumple. [El ejemplo con medios](../lean/Estudio_v12/Ejemplo.lean)

**Lectura.** Reaparece la alternativa de la v0.11: restringir la clase alta o renunciar a comparar. La compensación añade una tercera vía. Si una restricción breve puede compensarse con más libertad después, la monotonía vuelve a cumplirse.

## 5. Hasta dónde llega

**Resultado.** Sea un daño sin compensación posible, como la muerte, y supongamos la monotonía. Las premisas impiden que dos o más daños de un tipo pesen más que esa muerte exactamente cuando todos pueden compensarse del todo. Si no caben en los medios, hay un régimen que cumple todas las premisas y en el que esos daños pesan más. El caso de una persona frente a otra queda aparte, porque en él puede decidir la gravedad por sí sola. [Alcance de la reparación](../lean/Estudio_v12/Reparacion.lean)

**Resultado.** La clase de los daños sin compensación posible queda separada, pero la compensación no decide si esa clase impide sumar. Algunos regímenes con las cuatro premisas lo impiden siempre, como el que decide primero si un daño admite compensación. Otros no lo impiden, como el que decide primero si queda alguien sin compensar. [La compensación no decide la clase](../lean/Estudio_v12/Reparacion.lean)

Python comprueba el alcance en 138.964 casos, con dos a cinco personas frente a un daño sin compensación posible.

**Lectura.** Con medios finitos, el alcance es finito. La compensación nunca funda la relevancia de clase completa de la v0.11, que vale para cualquier número de personas. Sólo la funda hasta donde llegan los medios. Más allá, a ambos lados queda alguien sin compensar y la premisa no se pronuncia. Vuelve entonces el trilema de la v0.10 entre los pequeños pasos, la transitividad y la relevancia.

## 6. Menos alcance cerca de la frontera

**Ejemplo.** Supongamos 12 unidades de medios. Compensar del todo una molestia cuesta 1 unidad; una restricción breve, 2; y un dolor intenso, 4. Frente a una muerte, la compensación impide sumar exactamente hasta 12 molestias, 6 restricciones o 3 dolores intensos. [El ejemplo con medios](../lean/Estudio_v12/Ejemplo.lean)

**Lectura.** Si compensar cuesta más cuanto más grave es el daño, el alcance disminuye a medida que el daño se acerca a la frontera. Python lo comprueba con 56 vectores de costes crecientes y con medios de 0 a 20. El riesgo que señalaba la v0.11 se cumple sólo en parte. El escalón tiene un lugar fijo: separa no dejar a nadie sin compensar de dejar a alguien. Pero su alcance se gradúa, y es más corto precisamente en el par frontera, donde la objeción de Norcross pesa más.

## 7. Lo que gana y lo que no

**Lo que gana.** Dentro de su alcance, la reparación responde a Norcross. El daño compensable más grave no deja pérdida una vez compensado. El daño sin compensación posible deja una pérdida, por leve que sea. El salto no separa dos tamaños de daño, sino que alguien quede sin compensar o no. Además, la premisa no compara a unas personas con otras, porque cada persona juzga si la compensación la deja como estaba. Esto encaja con el rechazo del estudio a la comparación cardinal entre personas.

**Lo que no gana.**

- *Sólo justifica el plan completo.* No cubre salvar al uno y dejar sin compensar a los demás. Quien no compensa no puede apelar a la compensación.
- *Depende de quién elige.* Una institución con muchos medios tiene mucho alcance; quien rescata solo y sin medios no tiene ninguno. Python comprueba que, sin medios, la compensación no impide sumar nada.
- *No dice quién paga.* Los principios de reparación de la [v0.7](../lean/Estudio_v07/Auxilio.lean) se refieren a injusticias. Obligan al responsable y, si se admite la solidaridad, a quien puede ayudar sin perjuicio relevante para nadie. Un daño natural no tiene responsable, y compensarlo del todo suele costar. Por tanto, ninguno de los dos principios obliga a pagar esa compensación. Si la compensación ha de fundar la clase en los rescates, el estudio necesita otra premisa: un deber de compensar los daños naturales, por ejemplo mediante un seguro común. El modelo supone además que gastar esos medios no deja a nadie con una pérdida. Si los medios salen de otras personas, su pérdida también cuenta.
- *Cambia el primer juicio de Voorhoeve.* Según la propia premisa de compensación, tres postraciones permanentes sólo pueden pesar más que una muerte si no pueden compensarse del todo las tres. Si los medios bastan para que cada una de esas personas juzgue que ha quedado como estaba, la premisa prohíbe que su carga sea peor que la muerte. El juicio depende, por tanto, de lo que digan quienes viven con esa postración. [Reparación](../lean/Estudio_v12/Reparacion.lean)
- *Depende del juicio de cada persona.* Si alguien rechaza toda compensación, su daño pasa a ser un daño sin compensación posible. Así, la clase deja de ser una propiedad del tipo de daño y pasa a depender también de la persona.

## 8. Supuestos nuevos

El registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas de la [v0.10](estudio_v10.md#9-supuestos-nuevos) y la [v0.11](estudio_v11.md#7-supuestos-nuevos) siguen vigentes. Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Compensación: si todos los afectados por una carga pueden quedar compensados del todo, no es peor que otra que deja a alguien sin compensar | Premisa normativa propuesta | [v0.12](../lean/Estudio_v12/Reparacion.lean) | Sólo impide sumar hasta donde llegan los medios; más allá no se pronuncia. [`alcance_de_la_reparacion`](../lean/Estudio_v12/Reparacion.lean) |
| Compensar del todo: dejar a la persona, a su propio juicio, no peor que sin el daño | Definición | [v0.12](../lean/Estudio_v12/Reparacion.lean) | Si lo vivido durante el daño cuenta y nadie lo compensa, la capacidad es nula y la premisa no impide sumar nada. [`alcance_de_la_reparacion`](../lean/Estudio_v12/Reparacion.lean) |
| Monotonía: un daño más grave nunca es más fácil de compensar | Condición necesaria y suficiente | [v0.12](../lean/Estudio_v12/Reparacion.lean) | Sin ella, la gravedad y la compensación no admiten ningún régimen; con ella, alguno. [`alcance_de_la_compensacion`](../lean/Estudio_v12/Reparacion.lean) |
| Los medios para compensar son finitos | Supuesto descriptivo | [v0.12](../lean/Estudio_v12/Reparacion.lean) | Con medios finitos, la compensación no decide la relevancia de clase completa. [`la_compensacion_no_decide_la_clase`](../lean/Estudio_v12/Reparacion.lean) |
| Compensar cuesta más cuanto más grave es el daño | Supuesto descriptivo del ejemplo | [v0.12](../lean/Estudio_v12/Ejemplo.lean) | El alcance es menor cerca de la frontera. [`el_ejemplo_con_medios`](../lean/Estudio_v12/Ejemplo.lean) |
| Una restricción breve puede compensarse con más libertad después | Hipótesis alternativa | [v0.12](../lean/Estudio_v12/Ejemplo.lean) | Si no admite compensación y se compara con el dolor intenso, falla la monotonía. [`el_ejemplo_con_medios`](../lean/Estudio_v12/Ejemplo.lean) |
| La reparación funda que la clase impida sumar | Premisa candidata de la v0.11, examinada | [v0.11](estudio_v11.md) | Entendida como compensación, sólo funda la relevancia hasta donde llegan los medios. [`alcance_de_la_reparacion`](../lean/Estudio_v12/Reparacion.lean) |
| Hay un deber de compensar los daños naturales | Premisa candidata | [v0.12](estudio_v12.md) | — |

## 9. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Compensación (v0.12) | Rawls 1971, §5; Nozick 1974, pp. 32–33 | Ambos objetan que la suma trata a la sociedad como si fuera una sola persona. La v0.12 muestra que la compensación dentro de cada vida justifica no sumar sólo cuando la compensación se da de hecho. |
| Compensar del todo (v0.12) | Nozick 1974, cap. 4; Goodin 1989 | Nozick entiende la compensación como dejar a la persona al menos tan bien como estaba. Goodin distingue la compensación que repone medios para los mismos fines de la que ayuda a perseguir otros fines cuando los anteriores ya no son posibles. La v0.12 sólo cuenta como compensación plena la que la propia persona juzga suficiente. |
| Alcance cerca de la frontera (v0.12) | Norcross 1997 | Dentro del alcance, el salto separa no dejar pérdida de dejarla, no dos tamaños de daño. Pero el alcance es más corto precisamente en el par frontera. |
| Primer juicio de Voorhoeve (v0.12) | Voorhoeve 2014 | Según la premisa de compensación, tres postraciones permanentes sólo pesan más que una muerte si no pueden compensarse del todo. |

## 10. Balance

La aportación principal consiste en convertir la reparación en una premisa precisa y medir su alcance. Entendida como compensación, la reparación justifica con una razón propia del estudio que la clase impida sumar: nadie queda con una pérdida sin compensar y no hace falta comparar a unas personas con otras. Con esa razón, el escalón tiene un lugar fijo. Pero exige que lo más grave no sea más fácil de compensar. Además, sólo llega hasta donde llegan los medios, y su alcance es menor cerca de la frontera. Si lo vivido durante el daño no puede compensarse, no llega a ninguna parte. Más allá de su alcance, la compensación es compatible tanto con impedir la suma como con permitirla, y el estudio vuelve a la elección de la v0.10.

Quedan varias cuestiones abiertas. ¿Existe un deber de compensar los daños naturales? ¿Qué ocurre si alguien rechaza toda compensación? ¿Cómo se juzga antes del daño, cuando sólo hay un riesgo de morir que mucha gente acepta a cambio de algo? Falta también comparar cargas mixtas. Siguen abiertos, además, los puntos pendientes de las versiones anteriores.

## Fuentes

- Rawls, J. (1971). *A Theory of Justice*. Cambridge (Mass.): Harvard University Press, §5. [Resumen en la Internet Encyclopedia of Philosophy](https://iep.utm.edu/rawls/)
- Nozick, R. (1974). *Anarchy, State, and Utopia*. Nueva York: Basic Books, pp. 32–33 y cap. 4. [Fragmento en Open Yale Courses](https://oyc.yale.edu/sites/default/files/Nozick_2.pdf)
- Goodin, R. E. (1989). «Theories of Compensation». *Oxford Journal of Legal Studies* 9 (1): 56–75. Reimpreso en *Utilitarianism as a Public Philosophy*, Cambridge University Press, 1995, cap. 11. [Ficha](https://www.cambridge.org/core/books/utilitarianism-as-a-public-philosophy/theories-of-compensation/3943AA994076217D338C9D5014588BA5)
- Norcross, A. (1997). «Comparing Harms: Headaches and Human Lives». *Philosophy & Public Affairs* 26 (2): 135–167. [Texto](https://spot.colorado.edu/~norcross/Comparingharms.pdf)
- Voorhoeve, A. (2014). «How Should We Aggregate Competing Claims?». *Ethics* 125 (1): 64–87. [Repositorio de la LSE](https://researchonline.lse.ac.uk/id/eprint/55883/)
