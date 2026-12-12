# Auditoría filosófica y formal · Estudio v0.20

El 10 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.19 se conservan. Se compilaron con Lake las quince raíces y cada fuente nueva por separado. Los diecisiete programas Python terminaron correctamente. [Registro de la verificación](resultados_v20.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 7 teoremas nuevos, con lo que el total asciende a 383. Uno es un lema auxiliar: `suma_de_efectos`. Todos dependen sólo de `propext` y `Quot.sound`, axiomas lógicos estándar:

- en `una_verdad_suelta_puede_empeorar` y `la_verdad_al_agresor`, que se prueban sólo con `decide`, los introducen las instancias de decisión de la biblioteca básica;
- en los demás, también las tácticas de simplificación y la aritmética `omega`.

Ninguno usa `Classical.choice`. En una primera redacción de la prueba de `el_saldo_depende_de_quien_recibe` lo introducían las tácticas, entre ellas `omega` al cerrar una equivalencia. Se reescribió la prueba sin cambiar el enunciado.

`Saber` no importa nada. `Mentira` importa `Estudio_v19.Poblacion` y `Saber`, y `Difusion` importa `Estudio_v19.Poblacion`. El estudio cita sin importarlos tres resultados:

- `informacion_gratuita`, de la v0.6;
- `omision_informada_con_y_sin_deber`, de la v0.7;
- `lo_no_refutado_admite_contrarios`, de la v0.18.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `el_saber_sirve_a_quien_lo_tiene`, en parte definicional, con dos ejemplos | Cada opción tiene un efecto creído y uno real; se elige una opción que, según lo que se cree, ninguna otra supera para el propio fin; fines de querer el bien o dañar | Que con toda la verdad la elección sea la mejor para el propio fin es definicional. Lo sustantivo es la lectura: el efecto para el otro toma el signo del fin. Con un fin indiferente, el saber no cambia lo que puede elegirse. Los ejemplos del médico y del envenenador muestran el error en las dos direcciones. |
| `una_verdad_suelta_puede_empeorar`, contramodelo | Creencias puntuales, que pueden ser certezas falsas; quien elige quiere el bien | Si las demás creencias son verdaderas, corregir la que queda da toda la verdad, que nunca empeora; Python lo comprueba en todos los casos enumerados. Con información honesta y planes juzgados por lo que garantizan, vale el resultado contrario de la v0.6. |
| `la_mentira_decide_por_el_otro`, teorema | El fin de quien escucha distingue dos efectos; la mentira atribuye un efecto a la opción elegida y otro a las demás | Sin esa condición, como con un fin indiferente, ninguna mentira reduce lo que puede elegir quien escucha. Las opciones se identifican por su efecto real: si dos tienen el mismo, la mentira lleva a ese efecto, no a una de ellas. |
| `la_verdad_al_agresor`, comprobación con un veredicto de la vía personal | El nivel de vida del agresor no depende de que encuentre a la víctima; el silencio se representa con creencias iguales | Si la ocasión de dañar contara como un bien del agresor, la vía personal no aprobaría la mentira. Con otras creencias previas, el silencio podría llevar con seguridad a la víctima o alejar de ella. |
| `suma_de_efectos`, lema | Efectos iguales para todos: g para quien recibe ayuda y −h para quien recibe daño | — |
| `el_saldo_depende_de_quien_recibe`, teorema | Cada receptor afecta a una persona distinta; g mayor que 0 y h no negativo; vía personal y suma de la v0.19 | Con h = 0, la vía personal aprueba en cuanto un receptor quiere el bien; con h mayor que 0, exige que nadie quiera dañar. La suma cambia el daño de unos por el bien de otros. Si g = 0, nadie gana y la vía personal no aprueba nada. |
| `la_voluntad_no_se_ve`, teorema con un ejemplo | Cada receptor que quiere el bien se ve igual que alguno que quiere dañar; h mayor que 0; la regla sólo depende de lo que se ve | Si lo que se ve separa las voluntades, la regla que da el saber sólo a quien se ve que quiere el bien está aprobada: Lean lo comprueba en un ejemplo y Python en todos los casos enumerados. Con h = 0, publicar está aprobado si un receptor quiere el bien. |

## Circularidad, redundancia y alcance

1. **Definiciones.** Es definicional la primera parte de `el_saber_sirve_a_quien_lo_tiene`, y el estudio lo dice. También lo es la primera parte de la tesis de la revisión, que la conciencia sea condición necesaria del bien: el estudio la remite a la v0.15 y a la v0.19 sin añadir un teorema.
2. **Fines.** Las partes generales de `el_saber_sirve_a_quien_lo_tiene` y `la_mentira_decide_por_el_otro` valen para cualquier fin. Los ejemplos y las consecuencias para el otro sólo usan dos: querer el bien y querer dañar. Las voluntades reales mezclan fines, y el modelo no las representa.
3. **Voluntades fijas.** El modelo supone que el saber no cambia las voluntades. Es la cuestión que discutían Sócrates, Condorcet y Rousseau, y el estudio la deja abierta.
4. **Mentir y equivocarse.** El modelo sólo representa lo que cree quien escucha. No distingue la mentira del error de quien habla, ni representa su intención, que el estudio distingue del daño.
5. **Efectos homogéneos.** En `Difusion`, cada receptor afecta a una persona distinta, con el mismo bien o el mismo daño. Si varían, la vía personal sigue exigiendo que alguien gane y nadie pierda, y la suma compara totales. Si varios receptores afectan a la misma persona, el modelo no se aplica sin cambios.
6. **La probabilidad.** El cálculo de la sección 6 supone receptores independientes con la misma probabilidad de querer el bien, y sólo está en Python. Que la probabilidad de la vía personal baje con el número de receptores es general, porque exige que todos quieran el bien. Que la de la suma suba sólo se comprueba en los tres tamaños calculados.
7. **Registro.** La sección 10 del estudio añade 10 supuestos a los de la v0.9 a la v0.19, y todos enlazan un resultado formal. Se comprobó que cada teorema enlazado existe en el archivo indicado.
8. **Enumeraciones.** Python recorrió 16.275 problemas de elección, 38.500 correcciones de una sola creencia, 4.400 mentiras, 1.524 casos de transmisión y los grupos de hasta cuatro receptores con dos señales. Calculó también las probabilidades de la sección 6 con fracciones exactas. Son comprobaciones finitas y no sustituyen a las pruebas.
9. **Citas.** La única literal es la de Condorcet. Se cotejó con la traducción inglesa de 1802 que reproduce MacTutor, de la Universidad de St Andrews, y la traducción al español es propia.

    Las paráfrasis se cotejaron así:
    - las de Semmelweis y Haber, con sus biografías del Science History Institute;
    - la de Sócrates, con la cita del *Protágoras* (358b–c) en la entrada «Weakness of Will» de la *Stanford Encyclopedia of Philosophy*, no con el diálogo;
    - la de Good, con la entrada «Decision Theory» de la misma enciclopedia, no con el artículo;
    - las de Kant y Ross, con la entrada «William David Ross», sección 3, no con sus textos;
    - la de Rousseau, con la entrada «Jean Jacques Rousseau», sección 1, que fecha el discurso en 1751;
    - la del NSABB, con el artículo de CIDRAP del 30 de marzo de 2012;
    - la N4, con el estudio de la v0.6, y el testigo, con el de la v0.7.
