# Auditoría filosófica y formal · Estudio v0.15

El 10 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.14 se conservan. Se compilaron con Lake las diez raíces y cada fuente nueva por separado. Los doce programas Python terminaron correctamente. [Registro de la verificación](resultados_v15.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 10 teoremas nuevos, con lo que el total asciende a 349. Ninguno depende de axiomas distintos de los lógicos estándar:

- `solo_cuenta_quedarse_sin_nadie`, `hay_iff` y `conPrima_cumple` dependen sólo de `propext`.
- `el_deseo_y_el_tiempo`, `nivel_pos` y `tender_a_infinito_es_sumar` dependen de `propext` y `Quot.sound`.
- Los otros cuatro dependen además de `Classical.choice`:
  - en `la_prima_depende_de_ajenos` y `la_prima_contra_el_ultimo` procede de distinguir si un ser es o no el señalado;
  - `ser_infinito_exige_separar` lo hereda del ejemplo de la interrupción de la v0.14;
  - `el_ejemplo_del_ser_lejano` lo hereda de los dos teoremas generales.

`Conciencia` no importa nada. `Ejemplo` importa `Conciencia` y el módulo `Ejemplo` de la v0.14, del que reutiliza los daños, los niveles y el ejemplo de la interrupción; a través de él usa `separacion_necesaria` de la v0.11.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `solo_cuenta_quedarse_sin_nadie`, resultado definicional | Que haya conciencia es que alguien siga consciente | Una valoración que mire algo más que si queda alguien, por ejemplo cuántos quedan, deja de ser una prima por que haya conciencia. |
| `la_prima_depende_de_ajenos`, teorema | Prima sin límite; comparación habitual cuando queda alguien en las dos opciones; un conflicto | Sólo se usa una dirección de la comparación habitual: si una opción es mejor, también lo es para la comparación habitual. Sin conflicto, la prima no cambia ningún veredicto que la comparación habitual no dé ya. |
| `la_prima_contra_el_ultimo`, teorema | Prima sin límite; sólo queda un ser y prefiere morir | Con una prima con límite, el conflicto sólo aparece si la prima pesa más que la agonía para quien la sufre. |
| `el_deseo_y_el_tiempo`, resultado definicional y dos contramodelos | Instantes naturales; todo deseo sentido es una experiencia | El primer contramodelo cumple esa premisa y falsa que la conciencia haya existido siempre y que vaya a seguir. El segundo muestra que la definición de deseo de la v0.4 no exige sentir. |
| `nivel_pos`, lema del ejemplo | Niveles positivos | — |
| `tender_a_infinito_es_sumar`, ejemplo | Suma de niveles con los daños de la v0.14 | Es un modelo de coherencia, no una propuesta. Muestra que un peso que crece sin límite, pero finito en cada muerte, es compatible con todas las premisas de la v0.14 y con el juicio de quien sufre. |
| `ser_infinito_exige_separar`, contramodelo y ejemplo | Relevancia de clase con la clase de las muertes; gravedad del ejemplo de la v0.14 | Con el dolor intenso más grave que la muerte más corta, ningún régimen con gravedad cumple la relevancia. Con toda muerte más grave que lo pasajero, uno la cumple con pasos entre muertes. |
| `hay_iff` y `conPrima_cumple`, lemas del ejemplo | Tres seres, cuatro destinos, suma de niveles y prima sin límite | — |
| `el_ejemplo_del_ser_lejano`, ejemplo y contramodelo | Las del ejemplo; para quien lo sufre, el dolor intenso es más grave que perder una unidad, y la agonía más grave que morir | Comprueba que las condiciones de los dos teoremas generales pueden cumplirse a la vez. |

## Circularidad, redundancia y alcance

1. **Lecturas del bien.** La distinción entre la experiencia de los seres del universo y la propiedad del universo de contener conciencia es conceptual y no se formaliza. Los teoremas examinan la segunda lectura.
2. **Prima.** Sólo se formaliza la prima sin límite, que corresponde a la tesis del valor infinito. El estudio indica qué cambia con una prima con límite, pero no lo prueba.
3. **No depender de ajenos.** Es una premisa normativa propuesta, no un teorema. El teorema la presenta como la propiedad que la prima incumple. Python comprueba que la suma de niveles la cumple en todos los casos enumerados.
4. **Respetar al único afectado.** Se apoya en N1 y en el juicio de quien sufre. La relación entre ambos no se formaliza.
5. **Redundancia.** Que un deseo sentido se cumpla al ocurrir no se prueba de nuevo: es un caso del teorema `negacion_consciente_es_testigo` de la v0.7, que vale para cualquier acto consciente. El mismo resultado de la v0.7 para mundos posibles, `existencia_actual_no_fija_necesidad`, tiene en el modelo de instantes su análogo temporal.
6. **Improbabilidad.** El argumento de la improbabilidad y sus tres dificultades no se formalizan.
7. **Niveles.** Los niveles de los destinos (0, 3, 7 y 10) y la suma de niveles son una representación del orden de gravedad. No son una medida que el estudio adopte.
8. **Registro.** La sección 7 del estudio añade 7 supuestos a los de la v0.9 a la v0.14. De ellos, 6 enlazan un resultado formal. Se comprobó que cada teorema enlazado existe en el archivo indicado.
9. **Enumeraciones.** Python recorrió 64 opciones y 4096 pares de tres seres con cuatro destinos, 81 historias de cuatro instantes y una ventana de cinco personas con molestia, dolor intenso y seis muertes. Son comprobaciones finitas y no sustituyen a las pruebas.
10. **Citas.** El estudio sólo cita literalmente a el propio estudio, y esas citas se cotejaron con los estudios v0.4 y v0.6. Las paráfrasis se cotejaron así:
    - la de Kahane, con el texto del artículo en PubMed Central;
    - la de Lee, con el resumen indexado por un buscador, porque PhilArchive y PhilPapers rechazan el acceso automático. Los índices discrepan en el volumen y las páginas; se citan los de su ficha profesional. El enlace del estudio funciona en un navegador;
    - la de Scheffler, con la reseña de Nagel, no con el libro;
    - la de Locke, con el suplemento de la *Stanford Encyclopedia of Philosophy*;
    - las de Nagel y Strawson, con la entrada «Panpsychism» de la misma enciclopedia;
    - la de Chalmers, con su artículo;
    - la de Ginsburg y Jablonka, con la reseña de Birch, no con el libro.
