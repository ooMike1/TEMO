# Auditoría filosófica y formal · TEMO v0.10

El 9 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.9 se conservan. Se compilaron con Lake las cinco raíces y cada fuente nueva por separado. Los siete programas Python finalizaron correctamente. [Registro de la verificación](TEMO_resultados_v10.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 11 nuevos, que elevan el total a 312. De ellos, 2 no tienen dependencias axiomáticas reportadas: `ciclo_sin_eleccion_consistente` y `rescate_en_ciclo`. Otros 3 dependen sólo de `propext` y `Quot.sound`: `pequenos_pasos_llevan_a_agregar`, `con_transitividad_pasos_es_agregar` y `trilema_de_la_gravedad`. Los 6 restantes dependen además de `Classical.choice`. Estos axiomas lógicos estándar los introducen la aritmética automática (`omega`), las distinciones de casos y, en `hay_un_escalon`, la reducción al absurdo. Las fuentes nuevas no importan Mathlib ni versiones anteriores. `Regimenes` importa `Gravedad` y `Menu` importa `Regimenes`.

Como en versiones anteriores, una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Las siguientes condiciones deben leerse junto al enunciado antes de citar un resultado.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `sin_intercambios_solo_dominancia`, alcance exacto | Cargas (n, k) con n personas y gravedad k, ambos naturales; las premisas sólo hablan de cargas con n y k positivos. Número, gravedad y transitividad. «Peor» no se supone completa | Lo forzado es exactamente la dominancia. Python obtiene la dominancia como cierre transitivo de las dos premisas en 18 cargas. |
| `alcance_de_la_relevancia`, alcance exacto | Lo anterior más la relevancia entre las gravedades j y l, con j < l | La relevancia no fuerza ninguna comparación nueva, porque la dominancia la cumple. En particular, la prioridad del daño grave no se sigue. |
| `pequenos_pasos_llevan_a_agregar`, teorema | Transitividad. Pequeños pasos en cada nivel del tramo, para cualquier número de daños del nivel siguiente | Sin transitividad, las pretensiones relevantes tienen pasos y cumplen la relevancia entre los extremos. |
| `con_transitividad_pasos_es_agregar`, equivalencia | Transitividad | La dirección inversa es inmediata; la directa es el teorema anterior aplicado a cada subtramo. |
| `trilema_de_la_gravedad`, incompatibilidad | Pasos, transitividad y relevancia en un mismo tramo. No supone completitud | Cada premisa hace falta, como muestra la fila siguiente. |
| `cada_premisa_del_trilema_hace_falta`, tres contramodelos | Regímenes concretos entre las gravedades 1 y 3. La suma ponderada usa pesos; las pretensiones relevantes, la tasa 2 entre vecinos | Cada régimen cumple el número, la gravedad y dos premisas del trilema, e incumple la tercera. Los regímenes no son propuestas. |
| `hay_un_escalon`, teorema | Transitividad y relevancia entre j y l | El escalón dice «no peor», no «mejor». Su número n de daños graves puede ser mayor que uno. |
| `porClave_transitiva`, lema | Ordenación por una clave natural y, a igual clave, por un valor natural | Sirve para construir regímenes transitivos. |
| `el_escalon_puede_estar_en_cualquier_nivel`, familia de contramodelos | Umbral en k₀: los daños más graves que k₀ pasan siempre delante; a cada lado, un nivel más pesa como una persona más | Para cada k₀ del tramo, el escalón está exactamente en k₀ y hay pequeños pasos en los demás niveles. |
| `ciclo_sin_eleccion_consistente`, teorema | Tres opciones en ciclo. Elección binaria y alfa como hipótesis sobre dos predicados de elección. No se supone que la elección sea no vacía | Sin alfa, una regla que depende del menú elige (Python). Sin ciclo, hay elección consistente en todos los torneos comprobados. |
| `rescate_en_ciclo`, ejemplo | Grupos (1, 3), (3, 2) y (7, 1) bajo las pretensiones relevantes. Se prefiere salvar al grupo cuya carga sería peor | Ningún rescate se elige del menú completo con ambas condiciones. |

## Circularidad, redundancia y alcance

1. **Representación.** La gravedad es un número natural que las premisas usan sólo por su orden. Los regímenes de los contramodelos sí usan sumas y productos, pero sólo para construir ejemplos. Cada carga reúne a personas con el mismo daño; las cargas mixtas no se modelan.
2. **Número.** Se toma como premisa. La v0.8 lo obtuvo de cuatro premisas para personas en la misma situación.
3. **Relevancia y prioridad.** La relevancia se formula como «no peor», su forma más débil, de modo que el trilema es más fuerte con ella. La prioridad no se formaliza como premisa en Lean: el alcance de la relevancia muestra que no se sigue, y Python comprueba en qué regímenes vale.
4. **Escalón.** No afirma un salto entre dos daños concretos del mundo, sino entre dos niveles vecinos de la escala elegida. Si la escala es muy fina, el escalón cae entre daños muy próximos. La hipótesis sobre su lugar es filosófica y no se formaliza.
5. **Menús.** La regla de Python es un modelo simplificado al estilo de Voorhoeve, no su principio exacto. Mide la relevancia frente al daño más grave del menú y da a cada nivel el doble de peso que al anterior.
6. **Registro.** La sección 9 del tratado añade 9 supuestos a los 48 de la v0.9. De ellos, 8 enlazan un resultado formal. Se comprobó que cada teorema enlazado existe en el archivo indicado.
7. **Enumeraciones.** Python comprobó seis regímenes en 39 cargas y el cierre transitivo en 18. Recorrió 81 regímenes por tasas en 180 cargas, todos los torneos con tres y cuatro opciones, las 189 funciones de elección de cada torneo con tres opciones y 741 pares de grupos para la regla dependiente del menú. Son comprobaciones finitas: confirman los teoremas en ventanas acotadas y no los sustituyen.
8. **Citas.** El tratado no contiene citas literales. Las paráfrasis de Norcross se cotejaron con el texto del artículo, pp. 137–141 y 167. El caso de Jones se cotejó con la cita de la p. 235 recogida en Crooked Timber. Las de Arrhenius y Rabinowicz, Voorhoeve y Dorsey se cotejaron con sus resúmenes publicados. Las de Kamm, Temkin, Rachels y Sen se basan en las obras citadas y en presentaciones, sin cotejo con el texto completo.
