# Auditoría filosófica y formal · Estudio v0.26

El 11 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.25 se conservan. Se compilaron con Lake las veintiuna raíces y cada fuente nueva por separado. Los veintitrés programas Python terminaron correctamente. [Registro de la verificación](resultados_v26.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 7 teoremas nuevos, con lo que el total asciende a 438. Ninguno depende de axiomas distintos de los lógicos estándar:

- `si_la_intuicion_responde_a_la_verdad` y `lo_que_se_impone` no dependen de ningún axioma;
- `suma_igual` depende sólo de `propext`, que introduce `Nat.add_mul`, de la biblioteca básica;
- los demás dependen de `propext` y `Quot.sound`, que introduce la aritmética `omega`.

Ninguno usa `Classical.choice`. En una primera versión, `el_relato_no_vale_mas_que_la_experiencia` lo usaba a través de `Nat.lt_of_mul_lt_mul_left`, de la biblioteca básica. Se sustituyó ese paso por una distinción de casos con `Nat.mul_le_mul_left`.

`Origen` y `Relato` no importan nada. `Acuerdo` e `Imponerse` importan `Origen`. El estudio cita `la_asimetria_de_la_conciencia`, de la v0.18; ningún módulo nuevo la importa.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `suma_igual`, lema | Sumas sobre una lista | Términos proporcionales dan sumas proporcionales. |
| `suma_mayor`, lema | Igual | Si una suma supera a otra, algún término la supera. |
| `el_dilema_del_origen`, teorema | Lista finita de orígenes; cuentas naturales; indicio como en la v0.18; en (1), intuición que sale sólo del origen y origen que no sigue a la verdad; en (2), intuición que sale sólo del origen y es indicio | Sin la primera condición, véase el siguiente. Si el origen sigue a la verdad, la intuición puede ser indicio. Python: de 676 poblaciones, 40 con origen que no sigue a la verdad; 1.662 pares de población y regla con indicio, todos con un origen que sigue a la verdad. |
| `si_la_intuicion_responde_a_la_verdad`, contramodelo | Un origen, un caso con H verdadera y otro con H falsa; la intuición es la propia verdad | Muestra que la primera parte del anterior necesita que la intuición salga sólo del origen. Es un caso extremo, una facultad que no falla; Python encuentra 817 pares de población y regla con indicio aunque el origen no siga a la verdad. |
| `el_acuerdo_segun_el_origen`, teorema; la primera parte es un corolario del dilema | Origen común: la regla del acuerdo sólo mira el origen. Independencia: k ≥ 1 personas con las mismas frecuencias, y las frecuencias del acuerdo son potencias | Las potencias son la definición de independencia dentro de cada caso; Python construye las poblaciones de pares y tríos y lo comprueba en 243 casos. Con frecuencias distintas por persona saldrían productos, no potencias; no se formaliza. |
| `lo_que_se_impone`, teorema definicional y contramodelo | Deseo e intuición como rasgos de cada caso; un ejemplo con dos orígenes y deseo constante | La primera parte es definicional. La segunda muestra que ir contra el deseo no basta para ser indicio. Python: 27 de 225 poblaciones son de ese tipo. |
| `el_relato_no_vale_mas_que_la_experiencia`, teorema | El relato depende de H sólo a través de la experiencia; las dos frecuencias del relato tienen el mismo denominador; para leer la cuarta parte como comparación de cocientes, los totales son positivos | Si quien relata supiera algo de H por otra vía, la cuarta parte podría fallar. Python: 3.600 casos, y en 720 el relato vale estrictamente menos. |

## Circularidad, redundancia y alcance

1. **Definiciones.** La primera parte de `lo_que_se_impone` es definicional, y `si_la_intuicion_responde_a_la_verdad` es un ejemplo. `el_dilema_del_origen` es sencillo: suma términos proporcionales. `el_acuerdo_segun_el_origen` y `el_relato_no_vale_mas_que_la_experiencia` son aritmética sobre frecuencias. Lo que aportan está en lo que separan: tres lecturas de «algo más grande» y tres salidas del dilema. El estudio lo dice.
2. **Representación.** Los casos son finitos y las cuentas, naturales. El indicio es el de la v0.18. El origen es una variable abstracta que reúne la historia evolutiva y cultural; la intuición es sí o no. La independencia entre personas se representa con potencias.
3. **Premisas.** La versión no añade premisas normativas. La tesis de la revisión se conserva como hipótesis con el alcance que dice el estudio.
4. **Lecturas de los autores.** Street habla de actitudes y verdades valorativas, y de la relación entre ambas; expresar esa relación como frecuencias es una lectura del modelo. El reparto de las respuestas realistas entre las salidas del modelo es propio; la descripción de cada respuesta es la de la *Stanford Encyclopedia of Philosophy*. En Kant, «Anschauung» tiene un sentido técnico, y el estudio lo advierte. El estudio limita la primera tesis de James a lo vivido.
5. **Versiones anteriores.** La v0.26 no contradice la objetividad de la v0.4, el testimonio de la v0.7, el indicio y la propia conciencia de la v0.18, el error común de la v0.21 ni la aceptación de la v0.25. Aplica a la intuición el límite de la v0.18.
6. **Registro.** La sección 9 del estudio añade 7 supuestos a los de la v0.9 a la v0.25, y todos enlazan un resultado formal o el propio estudio. Se comprobó que cada teorema enlazado existe en el archivo indicado, y que existen las anclas de los estudios anteriores.
7. **Enumeraciones.** Python recorrió 676 poblaciones con 3 orígenes, con 8 reglas que miran sólo el origen y 64 que miran también la verdad, 243 casos de acuerdo, 225 poblaciones con deseo y 3.600 casos de relato. Son comprobaciones finitas y no sustituyen a las pruebas.
8. **Citas.** Se cotejaron las citas literales así:
    - las de James, con las lecciones XVI y XVII de *The Varieties of Religious Experience* en Project Gutenberg, libro 621;
    - la de Sidgwick, con el libro III, capítulo XI, § 2 de la séptima edición de *The Methods of Ethics* en Project Gutenberg, libro 46743;
    - las de Kant, con la edición de la Academia en korpora.org, V 31;
    - la de W. D. Ross, sólo con la primera mitad de la frase que transcribe la entrada «Intuitionism in Ethics» de la *Stanford Encyclopedia of Philosophy*, sección 1; la comparación con las percepciones se parafrasea a partir de esa entrada.

    El dilema de Street se parafrasea a partir del resumen del artículo, reproducido en Diversity Reading List, y sus datos se cotejaron con Crossref. Una copia en PDF del artículo se descargó dañada y no pudo leerse. Las respuestas de Copp, Enoch, Wielenberg y FitzPatrick se parafrasean a partir de la entrada «Morality and Evolutionary Biology», sección 4.1. Ninguno de esos textos se cita literalmente.

    En una respuesta previa a esta versión se dijeron dos cosas que el estudio corrige. Se dijo que una intuición que se impone contra el deseo «ya es la objetividad que pide el estudio». No lo es: muestra que la intuición no sale del deseo, mientras que la objetividad de la v0.4 es una propiedad de los deberes; la intuición es compatible con ella, pero no la prueba. Y se atribuyó a Sidgwick la exigencia de que coincidan personas y culturas sin contacto. Sidgwick pide acuerdo entre las mentes; la condición de independencia la añade la v0.26.
