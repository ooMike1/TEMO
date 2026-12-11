# Auditoría filosófica y formal · TEMO v0.30

El 11 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.29 se conservan. Se compilaron con Lake las veinticinco raíces y cada fuente nueva por separado. Los veintisiete programas Python terminaron correctamente. [Registro de la verificación](TEMO_resultados_v30.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 4 teoremas nuevos, con lo que el total asciende a 464. Ninguno depende de ningún axioma: `bueno_es_mejor`, `mejor_que_su_ausencia`, `mejor_que_lo_indiferente` y `sin_bien_supremo`.

La segunda parte de `sin_bien_supremo` prueba por inducción sobre la lista que alguna opción no es superada. No usa la lógica clásica: pide que «mejor» sea decidible y distingue los casos con esa decisión. Las partes con números concretos se comprueban con `decide`. `mejor_que_lo_indiferente` usa `Nat.not_lt` y `Nat.lt_of_le_of_lt`, que no dependen de axiomas.

`Ausencia`, `Indiferente` y `Supremo` importan `Bueno`, que define el axioma. `Indiferente` y `Supremo` importan además el módulo `Gravedad` de la v0.10, sólo por la definición de dominancia. No usan sus teoremas y por eso no heredan sus axiomas. El tratado cita resultados de la v0.10, la v0.22, la v0.27, la v0.28 y la v0.29.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `bueno_es_mejor`, teorema en (1) y (2) y modelo en (3) | «Bueno» y «mejor» para cada perspectiva; «bueno» sin comparación; el axioma como «lo bueno es mejor que lo que no es bueno»; los axiomas de la v0.29 como en `axiomas_de_la_verdad` | Sin asimetría, el axioma no impide que algo que no es bueno supere a algo bueno. Con los tres axiomas puede no haber nada bueno. Python: de 262.144 modelos, el axioma vale en 50.176. En 34.551 algo es mejor sin que ninguna de las dos cosas sea buena. En 1.024 conocer la verdad es mejor para todos y nada es bueno. |
| `mejor_que_su_ausencia`, teorema en (1) y modelos en (2) y (3) | El inverso del axioma, enunciado sólo para conocer e ignorar; cada estado con su ausencia; cuatro días que valen 5, 6, 1 y 0 | Con el inverso, los axiomas de la v0.29 dan algo bueno para todos. Con la definición de Brogan, lo bueno puede ser peor que lo que no lo es. Python: de 256 valoraciones, el axioma vale en 176 y falla en 80; en 172 hay un mal menor. |
| `mejor_que_lo_indiferente`, teorema en (1) y modelo en (2) | Estados indiferentes fijados de antemano, sin definirlos por la negación; la medida común como un valor natural; sin medida común, la dominancia de la v0.10 | Con medida común, el axioma se sigue de la definición; sin ella, no. Python: con medida común, en 4.096 combinaciones no hay excepción. Sin ella, de 511 conjuntos de estados indiferentes, el axioma falla en 248. |
| `sin_bien_supremo`, modelo en (1), teorema en (2) y modelo en (3) | Opciones en una lista finita; «mejor» transitivo, irreflexivo y decidible; sin medida común, la dominancia de la v0.10 | Con infinitas opciones, puede no haber ninguna que nada supere. Sin medida común, puede haber varias que nada supera y ninguna mejor que todas. Python: hay 242 órdenes sobre hasta cuatro cosas, y en todos alguna no es superada; 88 tienen algo mejor que todo y 154 no. De 511 conjuntos de situaciones con autonomía y saber, en 170 no hay ninguna mejor que todas. |

## Circularidad, redundancia y alcance

1. **Definiciones.** Varias partes son casi inmediatas:
    - las dos primeras de `bueno_es_mejor`, que aplican el axioma y, en la segunda, la asimetría;
    - la primera de `mejor_que_su_ausencia`, que aplica el inverso a los axiomas de la v0.29;
    - la primera de `mejor_que_lo_indiferente`, que muestra precisamente que, con una medida común, el axioma es una consecuencia de la definición.

    Lo sustantivo está en los contramodelos: los tres axiomas sin nada bueno, el día con café, el fallo del axioma sin medida común y la falta de una opción mejor que todas entre bienes sin medida común. El tratado lo dice.
2. **Representación.** «Bueno» es un predicado que no compara, y «mejor», una relación para cada perspectiva. La ausencia de un estado es otro estado fijado de antemano: así se lee la negación de Brogan. Los estados indiferentes se fijan de antemano, sin definirlos como los que no son mejores ni peores que su negación. La medida común es un valor natural. Sin medida común, «mejor» es la dominancia. Las opciones de la segunda parte de `sin_bien_supremo` forman una lista finita.
3. **Premisas.** La versión no cambia las normas N1 a N5. El axioma de la revisión entra como hipótesis de un teorema, igual que su inverso y que la asimetría, la transitividad y la decidibilidad de «mejor». La versión precisa en qué sentido es bueno el bien objetivo de la v0.29: en el comparativo. No cambia su enunciado.
4. **Lecturas de los autores.** Las definiciones de Brogan y de Chisholm y Sosa se toman de la entrada «Preferences» de la *Stanford Encyclopedia of Philosophy*, sin cotejar los artículos originales. La lectura comparativa del mal menor se atribuye a Aristóteles y a Leibniz por los pasajes citados. Lo que se dice de Anselmo y Gaunilo se toma de la v0.27.
5. **Versiones anteriores.** La v0.30 precisa la v0.29: su bien objetivo es comparativo, y sólo es bueno con una definición como la de Brogan. Reutiliza la dominancia de la v0.10 y la isla de Gaunilo de la v0.27. Repite, para este axioma, lo que la v0.22 y la v0.28 concluyeron sobre el deber.
6. **Registro.** La sección 8 del tratado añade 5 supuestos a los de la v0.9 a la v0.29, y todos enlazan un resultado formal. Se comprobó que cada teorema enlazado existe en el archivo indicado y que existen las anclas de los tratados anteriores.
7. **Enumeraciones.** Python recorrió:
    - 262.144 modelos del axioma;
    - 256 valoraciones de estados y ausencias;
    - 4.096 combinaciones con medida común y 511 conjuntos de estados indiferentes sin ella;
    - 242 órdenes y 511 conjuntos de situaciones.

    Son comprobaciones finitas y no sustituyen a las pruebas.
8. **Citas.** Se cotejaron las citas literales así:
    - la de Aristóteles, con la traducción de W. D. Ross del libro V de la *Ética a Nicómaco* en The Internet Classics Archive; el pasaje es del capítulo 3;
    - las de Leibniz, con la traducción de E. M. Huggard de la *Teodicea* en Project Gutenberg, libro 17147; la cursiva de «(*optimum*)» transcribe los guiones bajos de esa edición;
    - las que describen las definiciones de Brogan y de Chisholm y Sosa, con la entrada «Preferences» de la *Stanford Encyclopedia of Philosophy*, revisada en 2022.

    Los datos de Brogan 1919 se cotejaron con Crossref, y los de Chisholm y Sosa 1966, con la bibliografía de esa entrada.
