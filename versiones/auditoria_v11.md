# Auditoría filosófica y formal · Estudio v0.11

El 9 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.10 se conservan. Se compilaron con Lake las seis raíces y cada fuente nueva por separado. Los ocho programas Python finalizaron correctamente. [Registro de la verificación](resultados_v11.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 8 nuevos, que elevan el total a 320. De ellos, 2 no tienen dependencias axiomáticas reportadas: `separacion_necesaria` y `relevancia_monotona`. `el_bien_afectado_no_basta` depende sólo de `propext`, porque comprueba casos finitos con `decide`. `la_clase_no_bloquea_por_si_sola` depende de `propext` y `Quot.sound`. Los 4 restantes dependen además de `Classical.choice`, que introducen las distinciones de casos sobre la clase, la reducción al absurdo de `la_mayor_clase_separada` y la aritmética automática (`omega`). `Clase` no importa nada. `Ejemplo` importa `Clase` y el módulo `Gravedad` de la v0.10, del que toma el régimen de umbral.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Las siguientes condiciones deben leerse junto al enunciado antes de citar un resultado.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `separacion_necesaria`, teorema casi definicional | Tipos de daño cualesquiera. Gravedad dada como relación. Relevancia de clase para m positivo | Basta el caso m = 1. No usa el número ni la transitividad. |
| `alcance_de_la_clase`, alcance exacto | Gravedad transitiva, completa o no. Número, gravedad, transitividad y relevancia de clase | Con separación, el régimen «primero la clase y luego la dominancia» cumple las cuatro premisas. Sin ella, ningún régimen con gravedad tiene relevancia de clase. |
| `la_clase_no_bloquea_por_si_sola`, contramodelo | Gravedad transitiva. Un daño en cada clase | «Primero el número» cumple número, gravedad y transitividad, con clases separadas o no, y dos daños bajos superan a uno alto. Es un régimen tosco; la suma ponderada de la v0.10 da un contramodelo más verosímil. |
| `relevancia_monotona`, teorema | Transitividad y gravedad | Sin transitividad no se puede trasladar la relevancia de un par a otro. |
| `la_mayor_clase_separada`, caracterización | Gravedad transitiva. Clasificación de los daños que afectan a un bien básico | La clase es única y máxima. Elegir otra menor exige un criterio distinto de la clase. |
| `el_bien_afectado_no_basta`, ejemplo y contramodelo | Cuatro daños con gravedad completa: molestia, restricción breve, dolor intenso pasajero y muerte. El dolor intenso es más grave que la restricción breve | La clasificación por el bien afectado no queda separada. La mayor clase separada es la muerte, y la relevancia se reduce al par del dolor intenso y la muerte. |
| `con_gravedad_parcial`, modelo alternativo | La misma escala sin comparar el dolor intenso con la restricción breve | La clasificación por el bien afectado queda separada y admite un régimen. Ninguno de los dos daños es más grave que el otro. |
| `dos_juicios_sin_ciclo`, ejemplo | Escala de la v0.10 con la clase alta desde el nivel 4. Umbral en 3. La postración permanente cuenta como daño a la integridad física | Tres postraciones son peores que una muerte, y una muerte es peor que cualquier número de daños de nivel 1, con transitividad. Si la postración fuera de clase baja, el umbral cambiaría de lugar. |

## Circularidad, redundancia y alcance

1. **Separación.** El paso de la relevancia de clase a la separación es casi definicional: compara a una persona con otra. Lo sustantivo es su consecuencia para la clasificación de los daños reales, que depende de juicios de gravedad que el estudio no fija.
2. **Representación.** `Clase` admite cualquier tipo de daño y cualquier gravedad transitiva; no supone una escala numérica. `Ejemplo` usa `Fin 4` y la escala natural de la v0.10. Cada carga reúne a personas con el mismo daño; las cargas mixtas no se modelan.
3. **Mayor clase.** Que la clase alta deba ser la mayor clase separada es un criterio propuesto. Se apoya en que excluir un daño a un bien básico que la separación permite incluir no tendría razón de clase.
4. **Frontera.** La reducción a un solo par necesita una gravedad completa. Con una gravedad parcial puede haber varios pares frontera.
5. **Reparación.** La razón propuesta para que la clase impida sumar no se formaliza. Es una premisa candidata.
6. **Registro.** La sección 7 del estudio añade 7 supuestos a los 57 de la v0.9 y la v0.10. De ellos, 6 enlazan un resultado formal. Se comprobó que cada teorema enlazado existe en el archivo indicado.
7. **Enumeraciones.** Python recorrió las 19 y 219 gravedades transitivas sobre tres y cuatro tipos, con todas las clasificaciones: 3.656 pares, 1.776 separados. Comprobó en ellos el régimen «primero la clase», el contramodelo «primero el número» y la mayor clase separada. Comprobó también el ejemplo, la transitividad del umbral en 60 cargas y la condición alfa en 10.660 menús. Son comprobaciones finitas y no sustituyen a las pruebas.
8. **Citas.** El estudio no contiene citas literales. La paráfrasis de Mill se cotejó con el texto de Project Gutenberg. La de Norcross, con el artículo de 1997. Las de Dorsey, Arrhenius y Rabinowicz, y Voorhoeve, con sus resúmenes publicados.
