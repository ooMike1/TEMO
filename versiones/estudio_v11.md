# Estudio v0.11 · ¿Un escalón de clase?

¿Puede justificarse el escalón de la v0.10 como una diferencia de clase entre los daños que rompen la continuidad, la autonomía o la integridad y los que sólo restan bienestar pasajero? **Sólo en parte. Una clase puede fijar el lugar del escalón y conservar la transitividad, pero necesita una condición y una premisa, y todo su peso recae en un solo par de daños.** La condición es la separación: ningún daño de la clase baja puede ser más grave, para quien lo sufre, que uno de la alta. Clasificar por el bien afectado no la cumple si una restricción breve de la capacidad de decidir es menos grave que un dolor intenso pasajero. La premisa es que la clase impide sumar, y no se sigue de que haya clases. Con ambas, el estudio obtiene sin ciclos y sin depender del menú dos juicios que motivan el principio de Voorhoeve. [Demostraciones en Lean](../lean/Estudio_v11.lean)

La [v0.10](estudio_v10.md) se conserva íntegra. Esta versión examina la hipótesis que aquélla dejó planteada.

## 1. El problema

La v0.10 probó que quien conserva la transitividad y niega que bastantes molestias superen a una muerte tiene que admitir un escalón entre dos gravedades vecinas. Las premisas no decían dónde. La v0.10 propuso una hipótesis: el escalón separa los daños que rompen la continuidad, la autonomía o la integridad de los que sólo restan bienestar pasajero. Sería una diferencia de clase y no de grado. [El escalón](../lean/Estudio_v10/Gravedad.lean)

La idea tiene precedentes. John Stuart Mill llamó superior en calidad al placer que quienes conocen los dos no cambiarían por ninguna cantidad del otro. Dale Dorsey funda en una concepción del bienestar que ninguna cantidad de dolores de cabeza supera la pérdida de una vida buena. Alastair Norcross pregunta si la muerte tiene algo especial que la ponga por encima de cualquier número de daños menores, y lo duda.

**Modelo.** Cada daño es de un tipo. Para quien lo sufre, un tipo puede ser más grave que otro. Esta gravedad es transitiva, pero no se supone completa: la [v0.6](estudio_v06.md) ya advirtió que la continuidad, el bienestar, la autonomía y la integridad pueden mejorar por separado. Una carga (n, d) significa que n personas sufren cada una un daño del tipo d. Se conservan el número, la gravedad y la transitividad de la v0.10. Cada tipo pertenece a la clase alta o a la baja. La premisa nueva es la *relevancia de clase*: ningún número de daños de la clase baja es peor que un daño de la clase alta.

## 2. La condición de separación

**Resultado.** Si la clase impide sumar, las clases tienen que estar separadas: ningún daño de la clase baja puede ser más grave que uno de la alta. Basta comparar a una persona con otra. Si el daño bajo fuera más grave, la gravedad lo haría peor y la relevancia lo prohibiría. A la inversa, con clases separadas hay un régimen que cumple el número, la gravedad, la transitividad y la relevancia de clase: decide primero la clase y, dentro de cada clase, la dominancia. Lean prueba la equivalencia para cualquier gravedad transitiva, completa o no. [Alcance de la clase](../lean/Estudio_v11/Clase.lean)

Python recorre todas las gravedades transitivas sobre tres y cuatro tipos de daño, 19 y 219, con todas las clasificaciones. De 3.656 pares de gravedad y clasificación, 1.776 están separados. En todos, el régimen que decide primero la clase cumple las cuatro premisas exactamente cuando hay separación. [Enumeración independiente](pruebas_v11.py)

## 3. El bien afectado no basta

**Ejemplo.** Hay cuatro daños: una molestia, una restricción breve de la capacidad de decidir, un dolor intenso pasajero y la muerte. La restricción y la muerte afectan a un bien básico; la molestia y el dolor sólo restan bienestar pasajero. Si para quien los sufre el dolor intenso es más grave que la restricción breve, la clasificación por el bien afectado no está separada. Entonces ningún régimen con gravedad cumple la relevancia de clase, porque un dolor intenso ya es peor que una restricción breve. [El bien afectado no basta](../lean/Estudio_v11/Ejemplo.lean)

Hay dos arreglos.

**Restringir la clase alta.** Lean caracteriza la mayor clase separada dentro de los daños a un bien básico. La forman los daños tales que todo daño igual o más grave afecta también a un bien básico. Es única, y cualquier otra clase separada dentro de lo básico está contenida en ella. No es una elección arbitraria: la fijan la gravedad y el bien afectado. Una clase menor dejaría fuera daños a bienes básicos sin una razón de clase. En el ejemplo, la mayor clase separada es la muerte. [La mayor clase separada](../lean/Estudio_v11/Clase.lean)

El coste aparece si la gravedad de una muerte depende de cuánto futuro quita. Entonces hay muertes menos graves que algunos daños pasajeros, y la separación obliga a sacarlas de la clase alta. La clase deja de coincidir con un bien y vuelve a depender de grados.

**No comparar.** Si el dolor intenso y la restricción breve no se comparan, la clasificación por el bien afectado queda separada y admite un régimen con relevancia de clase. Encaja con la comparación por dimensiones de la v0.6. El coste es que el estudio no podría decir cuál de los dos daños es más grave para quien los sufre, aunque mucha gente lo juzgue sin dudar. [Con gravedad parcial](../lean/Estudio_v11/Ejemplo.lean)

Python confirma el ejemplo. Con la gravedad completa no hay separación y la mayor clase separada es la muerte; sin comparar esos dos daños, hay separación. En los 3.656 pares comprueba además que la mayor clase separada es única y coincide con la caracterización de Lean.

## 4. Todo recae en la frontera

**Resultado.** Con transitividad y gravedad, si la relevancia vale para un daño bajo frente a uno alto, vale para cualquier daño igual o menos grave que el primero frente a cualquiera igual o más grave que el segundo. [Relevancia monótona](../lean/Estudio_v11/Clase.lean)

**Lectura.** Con una gravedad completa, toda la relevancia de clase se reduce a un solo par: el daño más grave de la clase baja frente al más leve de la alta. En el ejemplo, tras restringir la clase alta a la muerte, todo depende de que ningún número de dolores intensos pasajeros sea peor que una muerte. Lean lo prueba para ese ejemplo. La objeción de Norcross se concentra en ese par: si los dos daños están muy próximos, la intuición de los pequeños pasos reaparece justo allí. [El bien afectado no basta](../lean/Estudio_v11/Ejemplo.lean)

## 5. La clase no impide sumar por sí sola

**Resultado.** La relevancia de clase no se sigue del número, la gravedad, la transitividad ni la separación. Un régimen que decide primero por el número cumple todas ellas y deja que dos daños leves superen a uno grave, siempre que cada clase tenga algún daño. La suma ponderada de la v0.10 es otro ejemplo, más verosímil. [La clase no bloquea por sí sola](../lean/Estudio_v11/Clase.lean)

**Lectura.** Que haya clases distintas no basta. Hace falta una premisa que diga por qué la diferencia de clase impide sumar. El estudio tiene un candidato propio, la [reparación](../lean/Estudio_v07/Auxilio.lean). Un daño pasajero deja a la persona en condiciones de seguir viviendo y de ser reparada; una pérdida de la clase alta destruye o daña sin remedio aquello con lo que se vive. Esta razón es una premisa normativa y no se ha demostrado. Además, también la reparación admite grados: lo perdido durante un daño pasajero largo tampoco se devuelve.

## 6. Lo que gana el estudio

**Resultado.** Supóngase que la clase alta empieza en el nivel 4 de la escala de la v0.10, con 4 una postración permanente, contada como daño a la integridad física, y 5 la muerte. El umbral de la v0.10 situado en 3 cumple el número, la gravedad, la transitividad, la separación y la relevancia de clase. En él, tres postraciones permanentes son peores que una muerte, y una muerte es peor que cualquier número de daños de nivel 1. [Dos juicios sin ciclo](../lean/Estudio_v11/Ejemplo.lean)

**Lectura.** Voorhoeve motiva su principio con dos juicios de este tipo: salvar a muchos de quedar postrados para siempre antes que a uno de la muerte, y a uno de la muerte antes que evitar un daño muy leve a una multitud. La v0.10 mostró que la regla de las pretensiones relevantes los obtiene a costa de la transitividad o de que la elección dependa del menú. La clase los da con transitividad. Python comprueba que, salvando siempre al grupo cuya carga no supera ninguna otra del menú, la elección cumple alfa en 10.660 menús. El precio no desaparece: se traslada a la frontera entre clases, que exige la premisa de la sección anterior.

## 7. Supuestos nuevos

El registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas de la [v0.10](estudio_v10.md#9-supuestos-nuevos) siguen vigentes. Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Relevancia de clase: ningún número de daños de la clase baja es peor que uno de la alta | Premisa examinada | [v0.11](../lean/Estudio_v11/Clase.lean) | No se sigue del número, la gravedad, la transitividad ni la separación. [`la_clase_no_bloquea_por_si_sola`](../lean/Estudio_v11/Clase.lean) |
| Separación: ningún daño de la clase baja es más grave que uno de la alta | Condición necesaria y suficiente | [v0.11](../lean/Estudio_v11/Clase.lean) | Sin ella, ningún régimen con gravedad tiene relevancia de clase; con ella, alguno la tiene. [`alcance_de_la_clase`](../lean/Estudio_v11/Clase.lean) |
| Gravedad para cada persona, transitiva y no necesariamente completa | Elección de representación | [v0.11](../lean/Estudio_v11/Clase.lean) | Si el dolor intenso y la restricción breve no se comparan, la clasificación por el bien afectado queda separada. [`con_gravedad_parcial`](../lean/Estudio_v11/Ejemplo.lean) |
| Clase alta: los daños a la continuidad, la autonomía o la integridad | Hipótesis de la v0.10, examinada | [v0.10](estudio_v10.md) | Con gravedad completa y un dolor intenso más grave que una restricción breve, no queda separada. [`el_bien_afectado_no_basta`](../lean/Estudio_v11/Ejemplo.lean) |
| La clase alta es la mayor clase separada dentro de los daños a un bien básico | Criterio propuesto | [v0.11](../lean/Estudio_v11/Clase.lean) | Es única y contiene a cualquier otra clase separada dentro de lo básico. [`la_mayor_clase_separada`](../lean/Estudio_v11/Clase.lean) |
| Par frontera: ningún número de los daños bajos más graves supera al daño alto más leve | Premisa decisiva | [v0.11](../lean/Estudio_v11/Clase.lean) | Con transitividad y gravedad, de ella se sigue la relevancia en los demás pares. [`relevancia_monotona`](../lean/Estudio_v11/Clase.lean) |
| La reparación funda que la clase impida sumar | Premisa candidata | [v0.11](estudio_v11.md) | — |

## 8. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Separación (v0.11) | Mill, *Utilitarianism*, cap. 2; Arrhenius y Rabinowicz 2005 | Mill define la superioridad en calidad como la que ninguna cantidad compensa. La v0.11 muestra que una superioridad de clase exige que ningún daño de la clase inferior sea más grave que uno de la superior. |
| Mayor clase separada (v0.11) | Dorsey 2009; Norcross 1997 | Dorsey funda la superioridad de una vida buena en una concepción del bienestar; Norcross duda de que la muerte tenga algo especial. La v0.11 muestra que la muerte sólo forma una clase separada si toda muerte es más grave que cualquier daño pasajero. |
| Dos juicios sin ciclo (v0.11) | Voorhoeve 2014 | La clase reproduce los dos juicios que motivan su principio, con transitividad y sin depender del menú, a cambio de la premisa en el par frontera. |

## 9. Balance

La aportación principal es convertir la hipótesis de la v0.10 en condiciones exactas. Una diferencia de clase puede justificar el escalón y fijar su lugar, con transitividad y sin depender del menú. Para ello las clases tienen que estar separadas en gravedad, y hay que aceptar como premisa que la clase impide sumar. Clasificar por el bien afectado no basta si un daño leve a un bien básico es menos grave que un daño pasajero intenso. Entonces hay que restringir la clase alta, y la mayor restricción coherente es única, o renunciar a comparar esos daños. En cualquier caso, todo el peso recae en el par frontera, y allí el estudio necesita una razón, como la reparación, que todavía no ha demostrado.

Quedan abiertos justificar que la clase impida sumar en el par frontera, decidir si la gravedad de una muerte depende del futuro que quita y comparar cargas mixtas. También siguen abiertos los puntos que dejaron pendientes las versiones anteriores.

## Fuentes

- Mill, J. S. (1863). *Utilitarianism*. Londres: Parker, Son, and Bourn, cap. 2. [Texto en Project Gutenberg](https://www.gutenberg.org/ebooks/11224)
- Arrhenius, G. y Rabinowicz, W. (2005). «Millian Superiorities». *Utilitas* 17 (2): 127–146. [Ficha](https://lup.lub.lu.se/record/776935)
- Dorsey, D. (2009). «Headaches, Lives and Value». *Utilitas* 21 (1): 36–58. [Ficha](https://ideas.repec.org/a/cup/utilit/v21y2009i01p36-58_00.html)
- Norcross, A. (1997). «Comparing Harms: Headaches and Human Lives». *Philosophy & Public Affairs* 26 (2): 135–167. [Texto](https://spot.colorado.edu/~norcross/Comparingharms.pdf)
- Voorhoeve, A. (2014). «How Should We Aggregate Competing Claims?». *Ethics* 125 (1): 64–87. [Repositorio de la LSE](https://researchonline.lse.ac.uk/id/eprint/55883/)
