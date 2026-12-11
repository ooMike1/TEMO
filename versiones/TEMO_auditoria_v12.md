# Auditoría filosófica y formal · TEMO v0.12

El 9 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.11 se conservan. Se compilaron con Lake las siete raíces y cada fuente nueva por separado. Los nueve programas Python terminaron correctamente. [Registro de la verificación](TEMO_resultados_v12.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 7 teoremas nuevos, con lo que el total asciende a 327. Sólo `compensacion_exige_monotonia` no tiene dependencias axiomáticas reportadas. Los otros 6 dependen de `propext` y `Quot.sound`, que introducen la aritmética automática (`omega`) y las comprobaciones finitas (`decide`). Ninguno depende de `Classical.choice`: las distinciones de casos se hacen sobre igualdades de números naturales, que son decidibles. `Reparacion` importa el módulo `Clase` de la v0.11. `Ejemplo` importa `Reparacion` y el módulo `Ejemplo` de la v0.11, del que toma los cuatro daños y sus dos gravedades.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado hay que leer junto a su enunciado las condiciones siguientes.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `lex_transitiva`, lema | Una clave natural y una relación transitiva | El orden por claves hereda la transitividad de la relación que decide los empates. |
| `compensacion_exige_monotonia`, teorema casi definicional | Gravedad y compensación. Basta tomar tantas personas como daños del tipo más grave pueden compensarse | No usa el número ni la transitividad. |
| `compensarPrimero_cumple`, construcción | Gravedad transitiva y monotonía | El régimen es tosco: tras la compensación, el número decide antes que la gravedad. Es un contramodelo, no una propuesta. |
| `alcance_de_la_compensacion`, alcance exacto | Gravedad transitiva, completa o no. Número, gravedad, transitividad y compensación | Con monotonía hay un régimen; sin ella, ninguno. |
| `alcance_de_la_reparacion`, alcance exacto | Gravedad transitiva, monotonía, un daño de capacidad nula y dos o más personas del otro lado | Con una persona a cada lado puede decidir la gravedad por sí sola. Sin monotonía las premisas no tienen modelo y la equivalencia fallaría. |
| `la_compensacion_no_decide_la_clase`, independencia | Monotonía. Un daño de capacidad nula y otro de capacidad positiva | La clase de capacidad nula queda separada. «Primero lo irreparable» cumple las premisas y la relevancia de clase; «primero compensar» las cumple y la rompe. |
| `el_ejemplo_con_medios`, ejemplo y contramodelo | Los cuatro daños de la v0.11, 12 unidades de medios, costes 1, 2 y 4, y la muerte sin compensación posible | Si la restricción breve no admite compensación, la gravedad completa no admite ningún régimen y la parcial sí. |

## Circularidad, redundancia y alcance

1. **Compensación.** La premisa sólo compara una carga en la que nadie queda sin compensar con otra en la que alguien queda sin compensar. No es la relevancia de clase con otro nombre, porque no se pronuncia cuando a ambos lados queda alguien sin compensar. Tampoco compara a unas personas con otras.
2. **Representación.** La capacidad es un número natural por tipo de daño. Cada carga reúne a personas con el mismo daño, y las cargas mixtas no se modelan. Los medios se dedican a compensar la carga elegida, y gastarlos no cuenta como pérdida para nadie.
3. **Lo vivido durante el daño.** No tiene una variable propia. Si no puede compensarse, se refleja en una capacidad nula.
4. **Juicio de cada persona.** Compensar del todo depende del juicio de la persona, pero el modelo fija la capacidad por tipo de daño. Que alguien rechace toda compensación no se modela.
5. **Monotonía y separación.** La monotonía implica la separación de la v0.11 para la clase de capacidad nula. Lo contrario no vale: la separación no ordena las capacidades positivas.
6. **Quién paga.** El modelo no dice quién aporta los medios. El tratado señala que los principios de reparación de la v0.7 no obligan a compensar un daño natural costoso. Ese deber queda registrado como premisa candidata.
7. **Registro.** La sección 8 del tratado añade 8 supuestos a los de la v0.9, la v0.10 y la v0.11. De ellos, 7 enlazan un resultado formal. Se comprobó que cada teorema enlazado existe en el archivo indicado.
8. **Enumeraciones.** Python recorrió las 19 y 219 gravedades transitivas sobre tres y cuatro tipos con todas las capacidades de 0 a 2: 513 y 17.739 pares, de los que 279 y 6.357 son monótonos. En ellos comprobó el régimen «primero compensar», el régimen «primero lo irreparable» y el alcance en 138.964 casos. Comprobó también el ejemplo y 56 vectores de costes crecientes con medios de 0 a 20. Son comprobaciones finitas y no sustituyen a las pruebas.
9. **Citas.** El tratado no contiene citas literales. La paráfrasis de Rawls se cotejó con la Internet Encyclopedia of Philosophy, que la sitúa en la p. 24 de *A Theory of Justice*; el tratado cita el §5 para no depender de la edición. La de Nozick sobre la entidad social se cotejó con el fragmento de las pp. 32–33 publicado por Open Yale Courses. La de su idea de compensación se cotejó con el índice del libro, que sitúa en el cap. 4 la sección sobre prohibición y compensación, y con la lección 15 del curso de Ian Shapiro en Open Yale Courses, que la presenta como dejar entero al perjudicado; no se cotejó con el texto del capítulo. La distinción de Goodin se cotejó con descripciones secundarias y con los datos bibliográficos del artículo, no con el artículo mismo. Norcross y Voorhoeve se cotejaron como en la v0.10 y la v0.11.
