# Auditoría filosófica y formal · Estudio v0.18

El 10 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.17 se conservan. Se compilaron con Lake las trece raíces y cada fuente nueva por separado. Los quince programas Python terminaron correctamente. [Registro de la verificación](resultados_v18.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 7 teoremas nuevos, con lo que el total asciende a 367. Ninguno depende de axiomas distintos de los lógicos estándar:

- `creer_sin_sentir`, `la_precaucion_es_la_regla_segura_mas_estrecha` y `los_casos` no dependen de ningún axioma.
- `superar_una_prueba_no_basta` depende de `propext`, que introduce la táctica de simplificación `simp_all`.
- `lo_no_refutado_admite_contrarios` y `la_asimetria_de_la_conciencia` dependen de `propext`, `Classical.choice` y `Quot.sound`. Usan la lógica clásica para pasar de «lo que se ve no decide la contraria» a «algún mundo que se ve igual cumple la afirmación», y para distinguir casos.
- `el_indicio_exige_diferencia` depende de los mismos tres. Los hereda de `cuando_el_silencio_favorece_la_aceptacion`, de la v0.8, y de la táctica aritmética `omega`.

`Saber` importa `Estudio_v08.Silencio`. `Mentes` y `Precaucion` importan `Saber`. El estudio cita sin importarlos `negacion_consciente_es_testigo`, `inscripcion_no_fija_vivencia`, `prediccion_imposible` y `testimonio_comprendido_no_identifica_objetividad`, de la v0.7, y el contramodelo T10 de la v0.4.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `lo_no_refutado_admite_contrarios`, teorema casi definicional | Mundos; una sola observación que reúne todas las pruebas repetibles; una afirmación es un predicado sobre los mundos | «No refuta P» equivale a «no decide la contraria», así que la equivalencia es casi definicional. Lo sustantivo es la lectura: tomado como criterio de verdad, el de la revisión admite contrarios. La vuelta de «no decide» a «no refuta» necesita la lógica clásica. |
| `superar_una_prueba_no_basta`, contramodelo | Cuatro mundos; una prueba con tres resultados; superar una prueba es que pueda refutar la afirmación y que el resultado no la refute | Refuta la versión simple de la corroboración. No formaliza la severidad de Popper, que el estudio aproxima con frecuencias en el resultado siguiente. |
| `el_indicio_exige_diferencia`, teorema | Frecuencias naturales de una muestra; quién siente se conoce por otra vía; reutiliza el resultado de la v0.8 | Sin otra vía para saber quién siente, no hay frecuencias que medir; en la conciencia ajena esa vía presupone un puente. Con igual frecuencia, o con la señal presente en todos, la proporción no sube. |
| `la_asimetria_de_la_conciencia`, teorema | Lo que el sujeto ve incluye lo que cree de sí mismo; simetría para el otro ser; lógica clásica | Sin la premisa de que creer exige sentir, `creer_sin_sentir` da un contramodelo. Sin la simetría, lo que se ve puede decidir si el otro siente, y un puente puede valer en todos los mundos. |
| `creer_sin_sentir`, contramodelo | Dos mundos que se ven igual; el ser cree que siente en los dos y siente en uno | Cumple el acceso a la propia creencia y la simetría aplicada al propio ser, y falsa que la creencia decida la propia conciencia. |
| `la_precaucion_es_la_regla_segura_mas_estrecha`, teorema en parte definicional | Reglas que sólo miran lo que se ve; seguridad y exactitud respecto de los mundos posibles | Que la precaución sea lo no refutado aplicado a «siente» es definicional. Lo sustantivo es que toda regla segura la incluya y que haya una regla exacta sólo si lo que se ve decide. Si se añaden mundos posibles, la precaución protege más. |
| `los_casos`, comprobación finita | Seis indicios estipulados de siete casos; cinco puentes; una precaución que descuenta el habla y la conducta imitadas, no el cuerpo; tres casos firmes estipulados | Se comprueba por cálculo en un modelo estipulado; no es una prueba general. Con otros indicios cambian los veredictos y la cadena de pasos. Descontar también los rasgos del cuerpo dejaría la precaución igual en estos casos, porque sólo el programa imita. |

## Circularidad, redundancia y alcance

1. **Definiciones.** Son casi definicionales la primera equivalencia de `lo_no_refutado_admite_contrarios` y la identidad entre la precaución y lo no refutado. El estudio las presenta como lecturas del criterio de la revisión, no como hallazgos.
2. **Lo que se ve.** Una sola función reúne todas las pruebas repetibles. No hay tiempo, pruebas sucesivas ni grados de precisión. Popper habla de teorías y de efectos reproducibles; el modelo, de afirmaciones sobre mundos.
3. **Simetría.** Es fuerte: todo mundo tiene un gemelo que se ve igual y en el que el otro ser siente justo al revés. Con una simetría parcial, los resultados valen sólo en los mundos que la cumplen.
4. **El indicio.** Las frecuencias son de una muestra con el mismo peso para cada ser. El teorema no mide cuánto sube la proporción, sólo si sube. Su uso en la conciencia ajena exige saber por otra vía quién siente, y el estudio lo señala.
5. **La propia conciencia.** La premisa de que creer que se siente exige sentir es casi definicional en el vocabulario del estudio, donde la autopercepción es una dimensión de la conciencia. Es sustantiva frente al ilusionismo, que el estudio describe por la exposición de Birch, no por el artículo de Frankish.
6. **Los casos.** Los indicios son estipulados y algunos, discutibles: que el pulpo responda al daño de forma flexible, que el robot aprenda por sí mismo a evitarlo y que el paciente no responda a nada. Los casos firmes son una elección. El testimonio cuenta como puente aunque la v0.6 ya advirtió que deja fuera a los vulnerables.
7. **La moral.** La sección 8 no añade teoremas. Remite a T10 de la v0.4 y a `testimonio_comprendido_no_identifica_objetividad` de la v0.7.
8. **Registro.** La sección 11 del estudio añade 8 supuestos a los de la v0.9 a la v0.17. Los 8 enlazan un resultado formal o el estudio. Se comprobó que cada teorema enlazado existe en el archivo indicado.
9. **Enumeraciones.** Python recorrió 44.790 casos de saber, 6.561 muestras de indicio, 2.656 modelos que cumplen las premisas de la asimetría y 1.554 modelos de precaución. Recalculó la tabla de casos con código propio. Son comprobaciones finitas y no sustituyen a las pruebas.
10. **Citas.** Las literales se cotejaron así:
    - la de Descartes, con el texto latino de las *Meditationes* en Project Gutenberg, libro 23306; la traducción es propia;
    - las de la v0.4, con su desarrollo.

    Las paráfrasis se cotejaron así:
    - la de Popper, con la cita de *The Logic of Scientific Discovery* (2002, p. 66) en Wikipedia y con la entrada «Karl Popper» de la *Stanford Encyclopedia of Philosophy*, §§2–6, no con el libro;
    - la de Russell, con la cita de «Is There a God?» en Wikipedia, no con los *Collected Papers*;
    - las de Mill, Hyslop y Jackson, Pargetter, Melnyk y Chalmers, con la entrada «Other Minds», §§1.1–1.2, y su bibliografía, no con las obras;
    - las de Birch, con el PDF de acceso abierto de *The Edge of Sentience*, pp. 1, 6, 124, 177, 317 y 320;
    - la de Frankish, con la exposición de Birch, p. 28, no con el artículo;
    - la del experimento de Owen, con Birch, p. 177, que cita a Owen et al. (2006) y a Monti et al. (2010); los datos de ambos artículos proceden de su bibliografía.

    El ejemplo de las leyes de Newton es un dato histórico general y no lleva fuente.
