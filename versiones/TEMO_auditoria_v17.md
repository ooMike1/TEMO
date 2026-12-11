# Auditoría filosófica y formal · TEMO v0.17

El 10 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.16 se conservan. Se compilaron con Lake las doce raíces y cada fuente nueva por separado. Los catorce programas Python terminaron correctamente. [Registro de la verificación](TEMO_resultados_v17.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 5 teoremas nuevos, con lo que el total asciende a 360. Ninguno depende de axiomas distintos de los lógicos estándar:

- `el_juego_limpio_depende_de_la_regla` y `los_casos` no dependen de ningún axioma.
- `el_cruce_maximiza_las_ventas`, `el_cartel_imita_al_vendedor_unico` y `el_precio_que_impide_inventar` dependen de `propext` y `Quot.sound`. Proceden de las tácticas automáticas de simplificación y aritmética, `simp` y `omega`; una prueba aparte confirma que `omega` introduce los dos por sí sola.

`Mercado` y `Pacto` no importan nada. El tratado cita `equilibrio_con_veto` de la v0.6 y `cuando_el_silencio_acredita_acuerdo` de la v0.8 sin importarlos.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `el_cruce_maximiza_las_ventas`, teorema | Precios y cantidades naturales; oferta creciente y demanda decreciente; se vende lo menor de las dos; un cruce entre dos precios seguidos | Sin una demanda decreciente falla: Python da una oferta 0, 1, 2, 3 y una demanda 3, 1, 3, 0 en que un precio alejado del cruce vende más. Si no hay cruce, el teorema no dice nada; en la ventana de Python, 910 de 44.100 pares no lo tienen. |
| `el_cartel_imita_al_vendedor_unico`, teorema | Coste por unidad constante y común; los miembros se reparten toda la demanda a cada precio | Con costes distintos entre los miembros, el beneficio conjunto deja de ser el de un vendedor único con un solo coste; no se formaliza. |
| `el_precio_que_impide_inventar`, teorema | Coste fijo positivo de inventar; coste por unidad de fabricar; se inventa sólo si el margen cubre el coste fijo | Con coste fijo nulo, el primer apartado falla: cualquier precio permite inventar. El teorema no dice qué precio debe cobrarse, sólo que los que no pasan del coste de fabricar dejan el acceso en cero. |
| `el_juego_limpio_depende_de_la_regla`, teorema casi definicional | Juego limpio con la condición de Simmons; todos los demás cumplen la regla | La obligación se define como la prohibición de la regla más la aceptación y el cumplimiento ajeno, así que prohíbe exactamente lo que la regla prohíbe. Si alguno de los demás no cumple, no obliga. Su interés está en el par ley y gremio. |
| `los_casos`, comprobación finita | Rasgos estipulados de nueve casos; cinco criterios; cada parte de un pacto, hecha por separado, no mueve el precio ni perjudica a nadie, salvo romper una garantía | Se comprueba por cálculo en un modelo estipulado; no es una prueba general. El apartado sobre el sindicato vale para cualquier criterio que sólo mire los cinco rasgos. Un rasgo más, como vender el propio trabajo o el poder de la otra parte, puede distinguirlo del cártel. |

## Circularidad, redundancia y alcance

1. **Composición.** Que un criterio que condena un pacto sin condenar sus partes incumpla la composición es definicional. Lo sustantivo es qué criterios la incumplen y en qué casos.
2. **Rasgos.** Son estipulados. «Fuera del margen» usa como referencia el precio que daría la competencia. Para el bar único y el inventor, ese precio es un contrafáctico. «Deja peor a alguien ajeno» compara con lo que había antes del acto, y por eso el invento no perjudica a nadie.
3. **Criterios.** Los cinco comparten la condena de la fuerza, el engaño, el privilegio y la garantía rota. Así sólo difieren en la lectura de la cláusula de la N4 sobre terceros. El privilegio se trata como fuerza contra quien querría competir, sin examinarlo aparte.
4. **Precio justo.** El modelo formal usa la medida de un mercado con competencia. La estimación común de Molina no se formaliza.
5. **Juego limpio.** Sólo se formaliza con la condición de Simmons y con todos los demás cumpliendo. La regla tácita no se formaliza aparte: se aplica el resultado de la v0.8.
6. **Compromiso tácito.** El principio de Scanlon no se formaliza. El tratado lo toma como premisa, simplificado a sus tres primeras condiciones, y aplica el resultado de la v0.8.
7. **Mercado.** Precios y cantidades son naturales. La resta de naturales trunca en cero, de modo que el margen por debajo del coste es cero en `el_precio_que_impide_inventar`. El beneficio del cártel se calcula en enteros.
8. **Registro.** La sección 11 del tratado añade 8 supuestos a los de la v0.9 a la v0.16. Los 8 enlazan un resultado formal. Se comprobó que cada teorema enlazado existe en el archivo indicado.
9. **Enumeraciones.** Python recorrió 44.100 pares de oferta y demanda con seis precios, 23.310 repartos de un cártel de dos miembros y 10.560 modelos de invento, y recalculó la tabla de casos con código propio. Son comprobaciones finitas y no sustituyen a las pruebas.
10. **Citas.** Las literales se cotejaron así:
    - la N4, con el tratado v0.6, y la lectura de la v0.9, con su registro;
    - las de Molina, con la traducción de New Direction y Fundación Civismo (2021), pp. 46 y 66, sobre el texto extraído del PDF de la editorial.

    Las paráfrasis se cotejaron así:
    - la de Smith, con el texto inglés de Project Gutenberg, libro I, cap. 10, parte 2;
    - la de Wertheimer, con la entrada «Exploitation» de la *Stanford Encyclopedia of Philosophy*, §2.1.3, §2.2.2.1 y §3, no con el libro;
    - las de Hart, Rawls, Nozick y Simmons, con la entrada «Political Obligation», no con las obras;
    - la de Scanlon, con la entrada «Promises», §3.1, que cita la p. 304.

    Los datos bibliográficos de estos autores proceden de las bibliografías de esas entradas.
