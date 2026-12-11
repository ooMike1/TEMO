# Auditoría filosófica y formal · TEMO v0.25

El 11 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.24 se conservan. Se compilaron con Lake las veinte raíces y cada fuente nueva por separado. Los veintidós programas Python terminaron correctamente. [Registro de la verificación](TEMO_resultados_v25.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 10 teoremas nuevos, con lo que el total asciende a 431. Ninguno depende de axiomas distintos de los lógicos estándar:

- `quien_puede_soltar` y `sigue_suma` no dependen de ningún axioma;
- `quitar_largo` y `quitar_deja` dependen sólo de `propext`, que introduce `List.mem_cons`, de la biblioteca básica;
- los demás dependen de `propext` y `Quot.sound`, que introducen la aritmética `omega` y la extensionalidad de funciones.

Ninguno usa `Classical.choice`. En una primera versión, `cabe` lo usaba porque los lemas de la biblioteca básica sobre quitar un elemento de una lista, `List.length_erase_of_mem` y `List.mem_erase_of_ne`, dependen de él. Se sustituyeron por una función propia, `quitar`, con dos lemas.

`Neutral`, `Atarse`, `Primero` y `Nihilismo` no importan nada. `Principio` importa `Neutral` y el módulo `Revelado` de la v0.23, y usa `lo_debido_sale_de_lo_mejor` y `lo_mejor_sale_de_lo_debido`. El tratado cita T10, de la v0.4, y `aceptar_revela`, de la v0.24; ningún módulo nuevo los importa.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `hay_deberes_no_decide`, teorema definicional | Una ética es lo que prohíbe en cada situación; dos pares distintos de situación y acto | Con un solo par, aceptar que hay deberes lo decide; Python lo comprueba con n = 1. La primera parte usa la extensionalidad. Python: n de 1 a 5. |
| `primero_elige`, lema | Opciones con igualdad decidible; dos opciones distintas; un rango que pone una por encima de las demás | Es el caso que usa el siguiente. Si las dos opciones fueran la misma, el deber las elegiría a la vez. |
| `el_primer_principio`, teorema; la tercera parte es la de la v0.23 | Dos lecturas del primer principio; el deber elige dentro del menú y puede cumplirse; dos opciones distintas | Las dos primeras partes son definicionales: el reparto entre bien y mal es la propia ética. La cuarta necesita opciones distintas. Python: de 189 deberes con 3 opciones, 13 cumplen alfa y beta; en cada par, 5, 5 y 3. |
| `quien_puede_soltar`, teorema definicional | Cada atadura prohíbe un acto y la suelta quien está atado, otro o nadie; basta poder soltar para tener el acto al alcance | Si soltar exigiera un acto con coste o un procedimiento, la atadura consigo mismo ataría hasta soltarse; es la dificultad de Kant. Python: 14.425 casos. |
| `sigue_suma`, lema | Iterar la justificación | Aritmética de iteraciones. |
| `quitar_largo`, lema | Quitar la primera aparición de un elemento | Sustituye a `List.length_erase_of_mem` sin el axioma de elección. |
| `quitar_deja`, lema | Igual | Sustituye a `List.mem_erase_of_ne` sin el axioma de elección. |
| `cabe`, lema: principio del palomar | Valores con igualdad decidible | Con infinitos valores distintos no hay lista que los contenga. |
| `el_primer_deber`, teorema | Todos los deberes están en una lista finita; cada deber se justifica con un solo deber o es un punto de partida | Con infinitos deberes cabe una cadena que no se repite; lo prueba la cuarta parte. Si un deber pudiera justificarse con varios, la cadena sería un árbol; no se formaliza. Python: 1.114 cadenas sin puntos de partida y 2.712 con ellos. |
| `el_nihilismo_segun_como_se_cuente`, teorema | Pesos naturales; tres formas de contar; valores naturales con una escala común entre éticas; el nihilismo va al principio de la lista, lo que no cambia ninguna suma | En el valor esperado, la ética sin valores contagia toda conducta. Con razones, una falta parcial de valor cambia el orden en 3.862 de 8.456 casos. En el modelo contagia incluso con peso 0, aunque una ética con peso 0 suele dejarse fuera. |

## Circularidad, redundancia y alcance

1. **Definiciones.** Casi todos los teoremas son definicionales. Lo son `hay_deberes_no_decide`, las dos primeras partes de `el_primer_principio` y `quien_puede_soltar`. Son sustantivos el palomar de `el_primer_deber` y la parte de la v0.23 sobre alfa y beta. El valor de la versión está en lo que distingue: cuatro sentidos de «principio». El tratado lo dice.
2. **Representación.** Una ética es una relación entre situaciones y actos. Cada deber se justifica con un solo deber. El número de deberes es finito. Los pesos y los valores son números naturales, y el valor esperado supone una escala común entre éticas.
3. **Premisas.** La versión no añade premisas normativas. La hipótesis del reconocimiento es una hipótesis alternativa que precisa la v0.18; la de la constitución se conserva a su lado. La pregunta de la revisión se responde con el alcance que dice el tratado.
4. **Lecturas de los autores.** Hobbes habla del soberano y de las leyes civiles; el modelo generaliza su razón, que quien puede atar puede soltar. Que Kant resuelva la dificultad haciendo que quien suelta no sea quien está atado es una lectura del modelo, no una fórmula de Kant. Las dos lecturas del primer principio de Tomás son elecciones de representación.
5. **Versiones anteriores.** La v0.25 no contradice la objetividad de la v0.4, la tesis de la v0.18 ni la aceptación de la v0.24. La aceptación que vuelve exigible un deber en la v0.24 es aceptación ante otro, el segundo caso de `quien_puede_soltar`, como el consentimiento real de la v0.13.
6. **Registro.** La sección 10 del tratado añade 7 supuestos a los de la v0.9 a la v0.24, y todos enlazan un resultado formal o el propio tratado. Se comprobó que cada teorema enlazado existe en el archivo indicado, y que existen las anclas de los tratados anteriores.
7. **Enumeraciones.** Python recorrió las éticas con 1 a 5 pares, 189 deberes con 3 opciones y 512 relaciones, 14.425 casos de ataduras, 1.114 cadenas sin puntos de partida y 2.712 con ellos, 146 casos de la ética uniforme, 2.114 de la ética sin valores y 8.456 de faltas parciales de valor. Son comprobaciones finitas y no sustituyen a las pruebas.
8. **Citas.** Se cotejaron las citas literales así:
    - las de Tomás de Aquino, con la *Summa Theologiae* I-II, cuestión 94, artículo 2, en el Corpus Thomisticum;
    - la de Hobbes, con el capítulo 26 del *Leviathan* en la edición de Project Gutenberg, libro 3207;
    - las de Kant, con la edición de la Academia en korpora.org: V 31 para la *Crítica de la razón práctica* y VI 417–418 para la *Metafísica de las costumbres*;
    - las de Aristóteles, con la traducción inglesa de G. R. G. Mure en The Internet Classics Archive;
    - las de Ross, con el artículo en PDF enlazado desde su página de autor, páginas 743 y 748–749.

    Los datos del artículo de MacAskill se cotejaron con Crossref. Su texto es de acceso restringido y no se pudo consultar. El tratado recoge su objeción sin cita literal, a partir de resúmenes de búsqueda, y lo dice. Las traducciones al español de las citas son propias.
