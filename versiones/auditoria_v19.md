# Auditoría filosófica y formal · Estudio v0.19

El 10 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.18 se conservan. Se compilaron con Lake las catorce raíces y cada fuente nueva por separado. Los dieciséis programas Python terminaron correctamente. [Registro de la verificación](resultados_v19.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 9 teoremas nuevos, con lo que el total asciende a 376. Tres son lemas auxiliares: `si_nadie_pierde`, `si_merecen_vivirse` y `suma_replicada`. Ninguno depende de axiomas distintos de los lógicos estándar:

- `la_cooperacion_tiene_un_limite` y `la_neutralidad_no_es_igualdad` no dependen de ningún axioma.
- `la_cooperacion_no_ve_quien_siente` depende de `propext`, que introduce la táctica de simplificación `simp`.
- `si_nadie_pierde`, `si_merecen_vivirse`, `suma_replicada` y `la_suma_llega_a_la_conclusion_de_parfit` dependen de `propext` y `Quot.sound`, que introducen las tácticas de simplificación y la aritmética `omega`. El último los hereda también de `pequenos_pasos_llevan_a_agregar`, de la v0.10.
- `la_cooperacion_basta_sin_sumar` y `crecer_de_uno_en_uno` dependen de `propext`, `Classical.choice` y `Quot.sound`. La lógica clásica la introduce `omega` al cerrar la prueba; en `crecer_de_uno_en_uno`, al probar una equivalencia. No corresponde a ninguna premisa.

`Poblacion` no importa nada. `Limite` importa `Estudio_v10.Gravedad` y `Poblacion`, y `Neutralidad` importa `Poblacion`. Del módulo importado de la v0.10, el estudio cita además `hay_un_escalon` y `el_escalon_puede_estar_en_cualquier_nivel`. Cita sin importarlo el resultado «Necesidad y veto» de la v0.6.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `si_nadie_pierde`, lema | Cada ser que ya existe es un par de niveles enteros, antes y después | Si alguien pierde, la suma de los que ya existen puede bajar aunque otro gane. |
| `si_merecen_vivirse`, lema | Sólo cuentan los niveles de los nuevos que sienten | Si un nuevo que siente tiene un nivel negativo, la suma de los nuevos puede restar. |
| `la_cooperacion_basta_sin_sumar`, teorema y dos contramodelos | Niveles enteros con 0 como vida neutra; vía personal con la condición sobre quien llega; suma y media como hipótesis | Sin la condición sobre quien llega, la vía personal aprobaría cambios que la suma rechaza, como crear una vida de nivel −5 para que otro gane una unidad. Los contramodelos separan la media y la suma de la vía personal: uno cumple la vía personal y falsa la subida de la media; el otro cumple la subida de la suma y falsa la vía personal. |
| `la_cooperacion_no_ve_quien_siente`, en parte definicional, con contramodelos | Un ser nuevo que no siente no tiene un nivel que cuente | Que la vía sólo mire a los que ya existen cuando los nuevos no sienten, y que no apruebe nada si alguien pierde, es definicional. Lo sustantivo es la lectura: la vía valora la cooperación, no la conciencia. Los ejemplos de la máquina, del ser que necesita cuidados y de la vida que no merece vivirse muestran sus veredictos frente a la suma y la media. |
| `suma_replicada`, lema | Población homogénea | — |
| `crecer_de_uno_en_uno`, teorema | Población homogénea; los que ya existen pasan todos al nuevo nivel; crece de uno en uno | La condición de la suma es exacta: cambia las pérdidas de los que ya existen por el nivel del nuevo. Con poblaciones heterogéneas, la relación entre los criterios es la de `la_cooperacion_basta_sin_sumar`. |
| `la_cooperacion_tiene_un_limite`, comprobación finita | Curva estipulada de diez niveles, que sube y después baja | Es un ejemplo, no una ley. Python comprueba en 16.807 curvas que, si el nivel más alto merece vivirse, la suma nunca prefiere una población menor que la primera que lo alcanza. |
| `la_suma_llega_a_la_conclusion_de_parfit`, teorema que reutiliza la v0.10 | Poblaciones homogéneas (n, k) con niveles naturales; la suma como relación; los pasos, entre niveles positivos | Con el nivel 0 los pasos fallan: ningún número de vidas neutras suma más que una vida buena. La vía personal no da pasos porque en cada uno los que ya existen bajan un nivel. |
| `la_neutralidad_no_es_igualdad`, teorema con veredictos comprobados | «Igual de buena» simétrica, transitiva y excluyente con «mejor»; la vía personal da B mejor que C | Sin la transitividad de «igual de buena», la neutralidad como igualdad no choca. La vía personal no compara A con B ni con C, y así da un modelo sin contradicción de la neutralidad como incomparabilidad. |

## Circularidad, redundancia y alcance

1. **Definiciones.** Son definicionales las dos primeras partes de `la_cooperacion_no_ve_quien_siente` y los veredictos de la vía personal en `la_neutralidad_no_es_igualdad`. El estudio los presenta como lecturas de la vía, no como hallazgos. El esqueleto del argumento de Broome es lógica elemental; lo sustantivo es qué premisa abandonar.
2. **Niveles.** Que los niveles sean enteros y que 0 sea una vida neutra es una elección de representación. La vía personal sólo usa el orden de los niveles de cada ser consigo mismo. La suma y la media usan los números de seres distintos, una comparación que el estudio no da por justificada.
3. **Alcance del modelo.** El cambio sólo añade seres y cambia niveles. No trata muertes ni poblaciones de personas distintas, de modo que la no identidad queda fuera y el estudio la señala como abierta. La cooperación no se modela: sólo su efecto en los niveles. La voluntariedad tampoco está en el modelo, y el estudio advierte que la vía personal aprueba igual una cooperación forzada.
4. **El límite.** La población homogénea y la curva son estipuladas. Que una población esté en el primer tramo o en el segundo es un supuesto descriptivo que el modelo no decide.
5. **Parfit.** La reutilización de la v0.10 lee «peor» como «mejor» y la gravedad como nivel de vida. El teorema de la v0.10 vale para cualquier relación, y la v0.19 sólo comprueba que la suma cumple sus premisas. La conclusión de Parfit se sigue sin sumar de los pequeños pasos y la transitividad; la suma es una relación que los cumple.
6. **La probabilidad.** El cálculo de la sección 8 supone vidas independientes con la misma probabilidad de ser buenas, y contar vidas buenas y malas es ya una forma de agregar. Sólo está en Python.
7. **Registro.** La sección 10 del estudio añade 9 supuestos a los de la v0.9 a la v0.18. Siete enlazan un resultado formal; los otros dos, la voluntariedad y la neutralidad como incomparabilidad, enlazan el estudio. Se comprobó que cada teorema enlazado existe en el archivo indicado.
8. **Enumeraciones.** Python recorrió 209.281 cambios de población, 16.807 curvas de nivel, 224 comparaciones de la conclusión de Parfit con los pasos de la suma, y las 912 parejas de relaciones sobre tres opciones que cumplen las premisas de la neutralidad. Calculó también la probabilidad de que haya más vidas buenas que malas. Son comprobaciones finitas y no sustituyen a las pruebas.
9. **Citas.** Las literales se cotejaron así:
    - la de Malthus, con el texto de la primera edición del *Essay* en Project Gutenberg, libro 4239, cap. 1; la traducción es propia;
    - la de la v0.4, con su desarrollo.

    Las paráfrasis se cotejaron así:
    - la de Smith, con el título del libro I, cap. III, y el pasaje del transporte por agua en Project Gutenberg, libro 3300;
    - la de Narveson, con la entrada «The Repugnant Conclusion» de la *Stanford Encyclopedia of Philosophy*, que le atribuye la idea con otros autores, no con el artículo;
    - la formulación de Parfit y el problema de la no identidad, con la misma entrada, no con el libro;
    - la de Kremer, con el resumen del artículo en IDEAS/RePEc;
    - la de Broome, con la reseña de Garrett Cullity en *Notre Dame Philosophical Reviews* (2005), no con el libro;
    - la de Rabinowicz, con el resumen del repositorio de la Universidad de Lund, y sus datos, con el repositorio de la LSE;
    - la de Temkin repite la de la v0.16.
